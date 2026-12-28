-- Prototyp Row-Level Security (EduKSX-Architektur #34): Rollen nach DB-Standard B5, Tabelle «Organisation», Vergleichstabelle ohne RLS.
-- Nur für eine leere Wegwerf-Datenbank; Kennwörter und Daten sind erfunden.
CREATE ROLE proto_migrate  LOGIN PASSWORD 'proto' NOSUPERUSER NOBYPASSRLS;
CREATE ROLE proto_runtime  LOGIN PASSWORD 'proto' NOSUPERUSER NOBYPASSRLS;
CREATE ROLE proto_platform LOGIN PASSWORD 'proto' NOSUPERUSER BYPASSRLS;
CREATE SCHEMA proto AUTHORIZATION proto_migrate;
-- Suchpfad an der Rolle: Laravel setzt ihn sonst je Verbindung mit SET, was im Transaktionsmodus eine fremde Verbindung trifft
ALTER ROLE proto_runtime IN DATABASE proto SET search_path = proto;
SET ROLE proto_migrate;
CREATE TABLE proto.notes (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  organization_id uuid NOT NULL,
  title text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX notes_org_created ON proto.notes (organization_id, created_at DESC, id DESC);
CREATE TABLE proto.notes_plain (LIKE proto.notes INCLUDING ALL);
INSERT INTO proto.notes (organization_id, title, created_at)
  SELECT ('00000000-0000-4000-8000-' || lpad((1 + g % 20)::text, 12, '0'))::uuid, 'Notiz ' || g, now() - g * interval '1 minute'
  FROM generate_series(1, 200000) g;
INSERT INTO proto.notes_plain (organization_id, title, created_at) SELECT organization_id, title, created_at FROM proto.notes ORDER BY id;
ALTER TABLE proto.notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE proto.notes FORCE ROW LEVEL SECURITY;
CREATE POLICY organization_isolation ON proto.notes
  USING (organization_id = NULLIF(current_setting('app.organization_id', true), '')::uuid)
  WITH CHECK (organization_id = NULLIF(current_setting('app.organization_id', true), '')::uuid);
-- Warteschlange von Laravel (keine Tabelle «Organisation»)
CREATE TABLE proto.jobs (id bigserial PRIMARY KEY, queue text NOT NULL, payload text NOT NULL, attempts smallint NOT NULL,
  reserved_at integer, available_at integer NOT NULL, created_at integer NOT NULL);
CREATE TABLE proto.results (id bigserial PRIMARY KEY, kind text NOT NULL, expected uuid, foreign_rows integer NOT NULL, own_rows integer NOT NULL, after_rows integer);
GRANT USAGE ON SCHEMA proto TO proto_runtime, proto_platform;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA proto TO proto_runtime, proto_platform;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA proto TO proto_runtime, proto_platform;
RESET ROLE;
ANALYZE;
