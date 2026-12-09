-- SaloneCart schema inventory (read-only; metadata only, no row data).
-- Run in the Supabase SQL Editor for the active project.
-- Export the single result row as CSV/JSON from the SQL Editor.
-- This is an inspection snapshot, NOT a restorable schema dump. For a canonical
-- schema-only dump, use: supabase db dump --linked --schema public -f supabase/schema.sql

select jsonb_pretty(
  jsonb_build_object(
    'project_ref', 'tqwopqxjmlfhejjcntlq',
    'schema', 'public',
    'captured_at_utc', to_char(
      now() at time zone 'UTC',
      'YYYY-MM-DD"T"HH24:MI:SS"Z"'
    ),
    'tables', (
      select jsonb_agg(
        jsonb_build_object(
          'name', t.table_name,
          'row_level_security_enabled', coalesce(pc.relrowsecurity, false),
          'force_row_level_security', coalesce(pc.relforcerowsecurity, false),
          'columns', (
            select coalesce(
              jsonb_agg(
                jsonb_build_object(
                  'name', c.column_name,
                  'ordinal', c.ordinal_position,
                  'data_type', c.data_type,
                  'udt_name', c.udt_name,
                  'nullable', c.is_nullable,
                  'default', c.column_default,
                  'identity', c.is_identity,
                  'generated', c.is_generated
                ) order by c.ordinal_position
              ),
              '[]'::jsonb
            )
            from information_schema.columns c
            where c.table_schema = t.table_schema
              and c.table_name = t.table_name
          ),
          'constraints', (
            select coalesce(
              jsonb_agg(
                jsonb_build_object(
                  'name', con.conname,
                  'type', con.contype,
                  'definition', pg_get_constraintdef(con.oid, true)
                ) order by con.conname
              ),
              '[]'::jsonb
            )
            from pg_constraint con
            join pg_class rel on rel.oid = con.conrelid
            join pg_namespace ns on ns.oid = rel.relnamespace
            where ns.nspname = t.table_schema
              and rel.relname = t.table_name
          ),
          'indexes', (
            select coalesce(
              jsonb_agg(
                jsonb_build_object(
                  'name', ix.indexrelid::regclass::text,
                  'definition', pg_get_indexdef(ix.indexrelid)
                ) order by ix.indexrelid::regclass::text
              ),
              '[]'::jsonb
            )
            from pg_index ix
            join pg_class rel on rel.oid = ix.indrelid
            join pg_namespace ns on ns.oid = rel.relnamespace
            where ns.nspname = t.table_schema
              and rel.relname = t.table_name
          ),
          'policies', (
            select coalesce(
              jsonb_agg(
                jsonb_build_object(
                  'name', p.policyname,
                  'command', p.cmd,
                  'roles', p.roles,
                  'using', p.qual,
                  'with_check', p.with_check
                ) order by p.policyname
              ),
              '[]'::jsonb
            )
            from pg_policies p
            where p.schemaname = t.table_schema
              and p.tablename = t.table_name
          )
        ) order by t.table_name
      )
      from information_schema.tables t
      join pg_namespace pn on pn.nspname = t.table_schema
      join pg_class pc on pc.relnamespace = pn.oid and pc.relname = t.table_name
      where t.table_schema = 'public'
        and t.table_type = 'BASE TABLE'
    )
  )
) as schema_snapshot;
