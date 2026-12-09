# Source Export Checklist

## FlutterFlow source

The linked project is the prompt-and-thread style FlutterFlow environment (FFX). FlutterFlow's current developer documentation says that this environment can provide compiled builds such as APK/AAB but does not offer source-code export or GitHub source sync. The .apk in the user's Downloads folder is a compiled package, not the Flutter/Dart project source.

FlutterFlow also documents a CLI export for its separate visual FlutterFlow Studio projects. Do not assume that CLI can export this FFX project. If the project is later moved to a CLI-supported Studio project, the documented export flow is:

1. Install the CLI with `dart pub global activate flutterflow_cli`.
2. Create an API token in the FlutterFlow account and store it locally; do not paste it into chat or commit it.
3. Run the documented `flutterflow export-code --project <project_id> --dest <destination> --token <token>` command.
4. Review the exported project and remove secrets, local caches, and machine-specific build outputs before publishing.

Official references: [FFX source-code limitations](https://docs.flutterflow.io/ffx/for-developers) and [FlutterFlow CLI exporting](https://docs.flutterflow.io/flutterflow-cli/exporting/).

## Supabase schema

The live Supabase project was inspected on 2026-12-09. A read-only inventory query is committed at `supabase/schema-snapshot.sql`; instructions and the verified project reference are in `supabase/README.md`.

The query output is metadata, not a restorable SQL dump. A schema-only dump can be created using the Supabase CLI as described in `supabase/README.md`. The FlutterFlow sidebar showed 24 logical tables, while the live public schema inventory returned 25 base tables; reconcile the difference before calling the schema final.

## Before publishing source or database files

- This GitHub repository is public; publish only materials intended for public access.
- Search for service-role keys, database passwords, access tokens, signing material, and real user/customer data; remove them.
- Keep APK/AAB binaries out unless there is a deliberate public distribution reason and their release status is verified.
- Confirm `.gitignore` excludes `.env`, credentials, IDE/build caches, and signing files.
- Review README setup steps against actual exported code and schema before declaring the delivery complete.

## Still outstanding

- A Flutter/Dart source export from a supported source-export environment (the current FFX project does not provide one).
- A canonical, restore-ready Supabase schema dump; the current committed query inventories metadata only.
- A reconciled table inventory and verified APK/AAB package, version, signature, and release status.
- Production payment provider configuration.

These are software-delivery dependencies, separate from the academic report.
