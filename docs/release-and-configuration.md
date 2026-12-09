# Release and Configuration Notes

## Verified from the app screens

- Product UI is branded **Salone Market**; FlutterFlow project currently appears as **SaloneCart**.
- Checkout supports dispatch-to-landmark and pickup-at-verified-hub choices in the UI.
- Orange Money (SL) is shown as **TEST MODE / NOT CONNECTED — Simulated Order**.
- Order confirmation states **TEST PAYMENT – NO FUNDS CHARGED**.
- The FlutterFlow Releases page showed the Google Play app setup step unfinished, a missing store description, and no version sent to testers.
- The user supplied an APK named `com.rashidathomas.project-0.1.0-1.apk`, file size 39,114,314 bytes. Its signature, package metadata, installability, and correspondence to the latest FlutterFlow screens have not been verified in this handoff.

## Before a real store submission

- Finish FlutterFlow Google Play setup, including the app ID/package identifier and store listing.
- Generate a signed Android App Bundle with an app version/build number and protect the signing key.
- Verify whether the supplied APK is a debug or release build, record its package ID/version/signing certificate, and test it on the intended Android device before using it as release evidence. Google Play normally requires an Android App Bundle for new releases; confirm current Play Console requirements at submission time.
- Complete Play Console internal testing and provide the required privacy policy, data safety details, screenshots, and store listing assets.
- Connect an approved payment provider through secure configuration and verify its callbacks/webhooks before enabling live payment. Never place provider secrets in source control or the mobile client.
- Confirm production Supabase project, authentication provider, RLS policies, storage buckets, backups, and environment separation.
- Ensure the catalogue has merchant-confirmed prices, stock, origin, ingredients/specifications, and accurate product photos.
- Keep the current demo/test order and all test-mode labels distinct from real production orders.

## Configuration placeholders

This handoff intentionally contains no `.env` values. The actual FlutterFlow/Supabase setup should use the platform's secure configuration and a documented list of variable names, with values supplied privately at build/release time.

