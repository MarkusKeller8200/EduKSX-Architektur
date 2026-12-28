<?php

use App\Rls\NoteJob;
use App\Rls\OrganizationContext;
use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;

function org(int $n): string
{
    return sprintf('00000000-0000-4000-8000-%012d', $n);
}

Artisan::command('rls:r1r2', function (): void {
    $this->line('R1 ohne Kontext: '.DB::table('notes')->count().' Zeilen');
    $seen = OrganizationContext::run(org(1), fn () => DB::table('notes')->distinct()->pluck('organization_id')->all());
    $this->line('R1 Kontext 1, ohne Scope: Organisationen '.json_encode($seen));
    $this->line('R1 nach der Transaktion: '.DB::table('notes')->count().' Zeilen');
    foreach (['insert fremd' => fn () => DB::table('notes')->insert(['organization_id' => org(2), 'title' => 'x']),
        'update auf fremd' => fn () => DB::table('notes')->limit(1)->update(['organization_id' => org(2)])] as $name => $write) {
        try {
            OrganizationContext::run(org(1), $write);
            $this->error("R2 {$name}: NICHT abgewiesen");
        } catch (QueryException $e) {
            $this->line("R2 {$name}: abgewiesen, SQLSTATE ".$e->getCode());
        }
    }
    $this->line('R2 fremde Zeilen ändern/löschen: '.OrganizationContext::run(org(1), fn () => DB::table('notes')->where('organization_id', org(2))->update(['title' => 'x'])
        + DB::table('notes')->where('organization_id', org(2))->delete()).' Zeilen');
});

// R3: ein Prozess; mehrere laufen gleichzeitig. mode=local ist der vorgeschlagene Weg, mode=session die verbotene Gegenprobe (SET ohne LOCAL)
Artisan::command('rls:r3 {org} {rounds} {mode=local}', function (): void {
    $own = org((int) $this->argument('org'));
    $foreign = $empty = $outside = 0;
    for ($i = 0; $i < (int) $this->argument('rounds'); $i++) {
        $query = fn () => DB::table('notes')->orderByDesc('created_at')->limit(5)->pluck('organization_id');
        if ($this->argument('mode') === 'local') {
            $rows = OrganizationContext::run($own, function () use ($query) {
                usleep(random_int(0, 2000));

                return $query();
            });
        } else {
            DB::select("select set_config('app.organization_id', ?, false)", [$own]);
            $rows = $query();
        }
        $foreign += $rows->reject(fn ($o) => $o === $own)->count();
        $empty += $rows->isEmpty() ? 1 : 0;
        $outside += $query()->count();   // ausserhalb der Transaktion: muss leer sein
    }
    $this->line(json_encode(compact('foreign', 'empty', 'outside')));
});

Artisan::command('rls:r4', function (): void {
    foreach (range(1, 200) as $i) {
        dispatch(new NoteJob($i % 5 === 0 ? null : org(1 + $i % 2)));   // jeder fünfte ohne Organisation
    }
});
Artisan::command('rls:r4-result', function (): void {
    foreach (DB::table('results')->selectRaw('(expected is null) as ohne, count(*) as jobs, sum(foreign_rows) as fremd, min(own_rows) as min_eigen, max(own_rows) as max_eigen')->groupByRaw('1')->get() as $r) {
        $this->line(json_encode($r));
    }
});

// R5: Liste (50 Zeilen, Seite 1 und 20) je 1000 Abrufe und Seite, getrennt ausgewertet. Beide Wege laufen in einer Transaktion mit Kontext, damit nur die Richtlinie zählt;
// «ohne Transaktion» zeigt den Preis der zusätzlichen Anweisungen
Artisan::command('rls:r5 {rounds=1000}', function (): void {
    $list = fn (string $table, int $page) => DB::table($table)->where('organization_id', org(3))->orderByDesc('created_at')->orderByDesc('id')->forPage($page, 50)->get();
    $noScope = fn (int $page) => DB::table('notes')->orderByDesc('created_at')->orderByDesc('id')->forPage($page, 50)->get();
    $variants = [
        'ohne RLS, ohne Transaktion' => fn (int $p) => $list('notes_plain', $p),
        'ohne RLS, mit Transaktion und Kontext' => fn (int $p) => OrganizationContext::run(org(3), fn () => $list('notes_plain', $p)),
        'mit RLS und Scope im Code' => fn (int $p) => OrganizationContext::run(org(3), fn () => $list('notes', $p)),
        'mit RLS, Scope fehlt im Code' => fn (int $p) => OrganizationContext::run(org(3), fn () => $noScope($p)),
    ];
    $times = [];
    for ($i = 0; $i < (int) $this->argument('rounds'); $i++) {
        foreach ([1, 20] as $page) {
            foreach ($variants as $name => $run) {   // abwechselnd, damit Schwankungen alle gleich treffen
                $start = hrtime(true);
                $run($page);
                $times["Seite {$page}, {$name}"][] = (hrtime(true) - $start) / 1e6;
            }
        }
    }
    foreach ($times as $name => $t) {
        sort($t);
        $this->line(sprintf('%-50s Median %.3f ms, p95 %.3f ms, Mittel %.3f ms', $name, $t[intdiv(count($t), 2)], $t[(int) (count($t) * .95)], array_sum($t) / count($t)));
    }
});
