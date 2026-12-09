# Backend Inventory (Screenshot-Verified)

This is an inventory from the user-provided FlutterFlow data-workspace screenshots, not a canonical database schema export. Exact column types, primary keys, constraints, RLS policies, triggers, and RPC definitions must be taken from Supabase/FlutterFlow exports before code is generated from them.

## Visible table counts

| Table shown in workspace | Visible records |
| --- | ---: |
| App configs | 1 |
| Audit logs | 1 |
| Cart items | 6 |
| Catalogue products | 12 |
| Category records | 1 |
| Conversations | 1 |
| Coupons | 1 |
| Customer addresses | 1 |
| Customer orders | 6 |
| Delivery zones | 1 |
| Inventory movements | 1 |
| Message records | 1 |
| Notification records | 1 |
| Order items | 1 |
| Payment attempts | 1 |
| Payment events | 1 |
| Return requests | 1 |
| Review records | 1 |
| Seller applications | 1 |
| Seller ledger entries | 1 |
| Seller orders | 1 |
| Seller profiles | 6 |
| Support tickets | 1 |
| Wishlist items | 1 |

The app history screenshot says “Adds 20 tables and starter rows,” while the visible sidebar lists 24 table names. Confirm the actual table count from the exported Supabase schema. The rows shown may include synthetic/demo data; verify before treating them as real business records.

## Relationships visible in table views

- Catalogue product rows refer to a seller profile; seller profiles display an owner.
- Cart item rows display product and seller references, quantity, and unit price.
- Customer orders are parent orders; order items show a parent order code and seller.
- Seller orders show parent order code, seller, customer, subtotal, ordered date, and owner.
- Payment attempts show currency, order code, provider reference, idempotency key, amount, creator, status, and provider.
- Seller applications carry submission date and review status; seller profiles carry verification state and rating.

These are only the visible links. Do not infer cascade behavior, ownership policies, or the production foreign-key layout from screenshots.

## Visible test payment record

The screenshot shows one payment attempt: currency `SLE`, order `T307-SAMPLE-001`, reference `T307-TEST-001`, idempotency key `test-idempotency-001`, amount `45,000`, status `Pending`, provider `Test mode`. Treat it as test evidence only; it is not proof of a successful real payment.

## Data handling

Before handoff, identify and remove or anonymize any real personal data. Do not commit raw production exports. Keep only synthetic seed data approved for coursework and never include credentials.

