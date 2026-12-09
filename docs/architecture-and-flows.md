# Architecture and User Flows

## Product purpose

Salone Market is a mobile-first, multi-seller marketplace concept for buyers and independent merchants in Sierra Leone. It brings local fashion and gara, handmade goods, food provisions, beauty products, and practical solar/phone essentials into one searchable catalogue. Prices are shown in NLe.

## Visible buyer journey

1. Browse the home catalogue or search by product/category; guest browsing is offered on authentication screens.
2. Open a product detail view with its image, seller, available quantity, price, and merchant-confirmation notes.
3. Add products from one or more sellers to the grouped cart; each seller has a separate subtotal and dispatch fee.
4. Enter recipient/contact and Sierra Leone locality/landmark details; choose direct dispatch or verified-hub pickup.
5. Place a test order. The screen says no funds are charged, and Orange Money is labelled not connected/test mode.
6. View parent order and seller sub-orders, fulfilment progress, and account/order history.

## Visible seller/admin concepts

- Buyers can choose a buyer or seller account type during registration.
- A prospective merchant applies for verified seller status; the account screen reports application status such as under review.
- Seller storefronts show seller identity/location, approved catalogue, and merchant details/policies.
- Screenshots of the data workspace show catalogue, seller, order, payment, inventory, review, support, and communication records.

## System boundary

The UI and app flows are hosted in FlutterFlow. Backend records are represented through the FlutterFlow-connected data layer and Supabase context supplied by the user. The exact generated client code, deployed Supabase URL/project ref, RLS policies, database DDL, authentication provider configuration, and release signing setup were not present in the local software workspace and are intentionally not guessed here.

## Trust and data rules

- Store prices as integer minor units only if that matches the actual database contract; confirm currency/units in exported schema before changing it.
- Do not equate palm oil with palm-kernel oil, mats with fabric, Thai rice with locally grown rice, or an image with verified merchant claims.
- Do not call test payments live or imply a payment provider has settled an order.
- Keep merchant verification and application approval as explicit states controlled by the responsible admin.
- Never add credentials or real customer data to this repository.

