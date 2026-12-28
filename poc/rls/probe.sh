#!/bin/sh
# Prototyp RLS: probe.sh <leerer Arbeitsordner>. Braucht PostgreSQL, pgbouncer, PHP mit pdo_pgsql und Composer.
set -eu
php=${PHP:-php}
hier=$(cd "$(dirname "$0")" && pwd); arbeit=$1; bin=$(ls -d /usr/lib/postgresql/*/bin | tail -1)
mkdir -p "$arbeit"; cd "$arbeit"
als() { if [ "$(id -u)" = 0 ]; then runuser -u postgres -- "$@"; else "$@"; fi; }
[ "$(id -u)" = 0 ] && chown postgres "$arbeit"
als "$bin/initdb" -D "$arbeit/pg" -A trust -U postgres >/dev/null
als "$bin/pg_ctl" -D "$arbeit/pg" -w -o "-p 5499 -k $arbeit" -l "$arbeit/pg.log" start >/dev/null
trap 'als "$bin/pg_ctl" -D "$arbeit/pg" -m fast stop >/dev/null; kill "$(cat "$arbeit/pgbouncer.pid")" 2>/dev/null || true' EXIT
psql -qh 127.0.0.1 -p 5499 -U postgres -c 'CREATE DATABASE proto'
psql -qh 127.0.0.1 -p 5499 -U postgres -d proto -v ON_ERROR_STOP=1 -f "$hier/setup.sql"
printf '"proto_runtime" "proto"\n' > userlist.txt; cp "$hier/pgbouncer.ini" .; chmod 644 userlist.txt pgbouncer.ini
als pgbouncer -q -d pgbouncer.ini
[ -d app ] || composer create-project -q --no-interaction laravel/laravel app '^12.0'
mkdir -p app/app/Rls; cp "$hier/OrganizationContext.php" "$hier/NoteJob.php" app/app/Rls/; cp "$hier/console.php" app/routes/console.php
cd app
export DB_CONNECTION=pgsql DB_HOST=127.0.0.1 DB_PORT=6499 DB_DATABASE=proto DB_USERNAME=proto_runtime DB_PASSWORD=proto DB_SCHEMA=proto \
  QUEUE_CONNECTION=database CACHE_STORE=array SESSION_DRIVER=array
# «prepares»: nativ (Vorgabe von Laravel), ohne (PGSQL_ATTR_DISABLE_PREPARES) oder emuliert (ATTR_EMULATE_PREPARES)
grep -q RLS_PREPARES config/database.php || sed -i "s/'search_path' => 'public',/'search_path' => env('DB_SCHEMA', 'public'), 'options' => match (env('RLS_PREPARES')) { 'ohne' => [PDO::PGSQL_ATTR_DISABLE_PREPARES => true], 'emuliert' => [PDO::ATTR_EMULATE_PREPARES => true], default => [] },/" config/database.php
direkt() { DB_PORT=5499 "$@"; }
sql() { psql -qAth 127.0.0.1 -p 5499 -d proto "$@"; }
echo '== R1, R2 (direkt)'; direkt "$php" artisan rls:r1r2
echo '== R3 über PgBouncer (Transaktionsmodus, 3 Verbindungen, 12 Prozesse)'
lauf() { # Modus, Umgang mit vorbereiteten Anweisungen
  p=''; for i in 1 2 3 4 5 6 7 8 9 10 11 12; do RLS_PREPARES=$2 "$php" artisan rls:r3 $((1 + i % 2)) 300 "$1" >"../r3-$1-$2-$i.txt" 2>&1 & p="$p $!"; done; wait $p || true
  echo "-- $1, Anweisungen $2"; cat ../r3-"$1"-"$2"-*.txt | grep -oE '\{.*\}|SQLSTATE\[[0-9A-Z]+\]' | sort | uniq -c
  echo "   $(cat ../r3-"$1"-"$2"-*.txt | grep -c '^{') von 12 Prozessen bis zum Ende gelaufen"
}
lauf local nativ; lauf local ohne; lauf local emuliert; lauf session ohne
echo '== R4 ein Worker, 200 Jobs'; direkt "$php" artisan rls:r4; direkt "$php" artisan queue:work --stop-when-empty -q; direkt "$php" artisan rls:r4-result
echo '== R5 Leistung (direkt)'; direkt "$php" artisan rls:r5 1000
echo '== Nebenwirkungen'
echo "Migration (Eigentümer, FORCE) ändert ohne Kontext: $(sql -U proto_migrate -c 'WITH u AS (UPDATE proto.notes SET title = title RETURNING 1) SELECT count(*) FROM u') Zeilen"
echo "Plattformrolle (BYPASSRLS) sieht: $(sql -U proto_platform -c 'SELECT count(*) FROM proto.notes') Zeilen"
"$bin/pg_dump" -h 127.0.0.1 -p 5499 -U proto_migrate -d proto -t proto.notes >/dev/null 2>dump.txt && echo 'pg_dump als Eigentümer: ok' || echo "pg_dump als Eigentümer: $(grep -m1 -i 'row-level\|error' dump.txt)"
