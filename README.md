# Salone Market — Software Handoff

This folder is the software handoff pack for the TECH307 Salone Market mobile marketplace project. It includes the APK supplied by the user, records the implemented product, visible app flows, backend inventory that can be verified from project screenshots, and the current release/testing boundaries.

The linked GitHub repository is public. Its first commit will contain documentation only; the APK and raw screenshots remain in this local ZIP pending a review for identifying information and binary contents.

## Important: this is not the FlutterFlow source export

The app is hosted in FlutterFlow. The user supplied `builds/com.rashidathomas.project-0.1.0-1.apk` (39,114,314 bytes). This is an Android package, not the editable FlutterFlow source project. The local workspace still does not contain generated Flutter source or canonical Supabase migration files. Do not treat this APK or the documentation here as a substitute for those artifacts. Add the FlutterFlow source export and verified Supabase schema before calling this a complete source-code delivery.

## App and current status

- App name: **Salone Market** (FlutterFlow project name currently shown as **SaloneCart**).
- FlutterFlow project ID: `project_01M827YEDDW2W9KNTGVQF88T9S`.
- Product: a Sierra Leone multi-seller marketplace, with prices displayed in Sierra Leonean leones (NLe).
- Screens evidenced: home/catalogue, search, product details, seller storefront, multi-seller cart, checkout, order confirmation/tracking, account/orders, sign-in, sign-up, and live catalogue.
- The FlutterFlow activity reports that account creation, sign-in, sign-out, and password reset connect to the app backend. The project UI still needs an implementation/source export for independent review.
- Payment screen explicitly identifies Orange Money as **test mode / not connected**. Test orders say **no funds charged**. Do not describe payment processing as live.
- FlutterFlow Releases showed Google Play setup not complete, no description in the store listing, and no version sent to testers. This pack does not claim a Play Store release.

## Product and marketplace scope

The catalogue is organized around local commerce: Fashion & Gara, Handmade & Home, Food & Provisions, Beauty & Personal Care, and Solar & Phone Essentials. Product names and claims should follow merchant confirmation. The project evidence includes listings such as African-print headwrap/head tie, embroidered kaftan and tunic, indigo patterned textile, leather sandals, packaged rice, cocoa nibs, and other local-market goods. Images alone do not verify product origin, materials, ingredients, specifications, or seller identity.

## Pack contents

- `docs/architecture-and-flows.md` — user journeys and system boundaries visible in the app.
- `docs/backend-inventory.md` — screenshot-verified tables, relationships, and record-count discrepancies.
- `docs/release-and-configuration.md` — known setup needed before real release.
- `docs/evidence-index.md` — evidence files and what they demonstrate.
- `docs/source-export-checklist.md` — exact FlutterFlow/Supabase files still needed to make this a reproducible source handoff.
- `builds/` — user-supplied Android package; signing status and install verification have not been checked here.
- `supabase/README.md` — why no invented SQL schema is included.
- `evidence/screenshots/` — final app screenshots supplied for the handoff ZIP (not included in the public GitHub commit).

## Security

Never commit Supabase service-role keys, payment secrets, signing keystores, passwords, personal customer data, or real payment credentials. Use environment-specific configuration and placeholders. Keep the repository private until its contents have been reviewed for secrets and personal data.

## How to complete the software delivery

1. Export/download the FlutterFlow source project from the project owner account and put it in `source/flutterflow/` (or link the generated FlutterFlow GitHub repository here).
2. Export the real Supabase schema and safe seed data; review for personal data and secrets before placing it under `supabase/`.
3. Include the Android build artifact only if one was generated and tested; label debug/test builds clearly.
4. Update the release status and evidence index with actual export/build dates and tested device/build identifiers.
5. Create a private GitHub repository, push this folder and the approved source export, then create the required ZIP from the committed software folder.

See `docs/source-export-checklist.md` before submitting this as the final software package.

