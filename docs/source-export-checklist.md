# Source Export Checklist

The local handoff does not yet contain the FlutterFlow-generated app source. Use the FlutterFlow project owner account to export/download the project code or connect its generated GitHub repository. Then place/link the resulting files as follows:

1. `source/flutterflow/` — generated Flutter/Dart app source, assets, project configuration, and lockfile. Do not include machine-specific build output or local caches.
2. `supabase/migrations/` — canonical database migrations or schema export, reviewed against the live project. Include safe synthetic seed data only.
3. `android/` — include the Android project only if FlutterFlow's export provides it. Do not commit keystores, signing passwords, or release credentials.
4. `builds/` currently contains the APK supplied by the user. Verify signature, package ID/version, installability, and whether it corresponds to the latest app before labelling it debug/internal-test/release. Never label a test package production-ready.
5. Update this checklist with FlutterFlow project export date, FlutterFlow version if available, Supabase schema export date, Android package ID, and build version.

## Before publishing source

- Search for secrets, service-role keys, access tokens, passwords, signing material, and user/customer data; remove them.
- Confirm `.gitignore` excludes `.env`, local config with credentials, IDE/build caches, and signing files.
- Verify README setup steps against the actual exported code rather than assumptions.
- Confirm the selected GitHub account and make the repository private until reviewed.

## Not supplied yet

- FlutterFlow source-code ZIP/repository.
- Canonical Supabase schema and RLS policies.
- FlutterFlow build metadata and verified APK/AAB package/version/signing details.
- Production payment provider configuration.

These are dependencies for a complete software delivery, not missing academic report sections.

