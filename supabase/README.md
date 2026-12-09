# Supabase schema handoff

The connected active SaloneCart backend was inspected on 2026-12-09. The active project reference is `tqwopqxjmlfhejjcntlq`; the dashboard showed a healthy database and the latest migration label `tech307_profile_trigger_and_storage`.

A read-only SQL inventory query returned 25 public base tables. It includes columns, types, nullability/defaults, identity/generated flags, constraints, indexes, RLS enabled/forced flags, and table policies. The FlutterFlow data sidebar showed 24 logical tables, so reconcile the table-count/name difference against the app before treating either list as canonical.

## Files here

- [`schema-snapshot.sql`](schema-snapshot.sql) is a read-only metadata inventory query. Run it in Supabase SQL Editor and export its single result as CSV/JSON. It contains no row data.
- A full restore-ready SQL export is not yet committed. The inventory query is not a replacement for a `pg_dump` schema export.

## Create a canonical schema-only dump

On a trusted computer with the Supabase CLI installed:

1. Run `supabase login` and authenticate in the browser.
2. In a local checkout of this repository, run `supabase link --project-ref tqwopqxjmlfhejjcntlq`. Enter the database password only in the CLI's secure prompt; never paste it into chat or commit it.
3. Run `supabase db dump --linked --schema public --file supabase/schema.sql`.
4. Review the generated SQL for secrets or environment-specific configuration, then commit it only after checking the repository contents.

The Supabase CLI dump is schema-only by default. It does not include customer/order records. Supabase-managed schemas such as `auth` and `storage`, and extension-owned schemas, are excluded from the dump; document any required storage bucket setup separately. See the [Supabase CLI reference](https://supabase.com/docs/reference/cli/introduction).

## Safety

This repository is public. Never commit database passwords, service-role keys, access tokens, signing material, environment files, or real customer data. Use synthetic seed rows only, after review.
