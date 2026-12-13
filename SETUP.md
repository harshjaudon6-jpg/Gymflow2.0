# GymFlow v1.3 setup

This release builds on your working v1.2 Supabase project. It adds gym profile details, printable payment receipts, CSV exports, and extra dashboard metrics. Existing member edit/delete, expiry status, attendance and payments remain.

## Upgrade your existing Supabase database
1. Open Supabase Dashboard → SQL Editor → New query.
2. Open `upgrade_v1_3.sql`, copy all its SQL, and click Run.
3. This adds only three optional columns to `gyms`: phone, address and logo_url. It does not delete existing data.

## Configure and deploy
1. Copy your already-working `config.js` from v1.2 into this folder. Do not share its contents publicly; never use a service_role/secret key.
2. Upload all files in this folder to the same HTTPS hosting location, replacing the old app files.
3. Open the website, sign in with your existing Supabase owner account, and check the dashboard.

## Test the new features
- Settings → Gym profile: save gym name, phone and address.
- Payments: use Receipt on a payment, then Print / Save as PDF.
- Settings → Export data: download members and payments CSV files.
- Confirm existing members and records are still present.

## Important limitations
This is still an MVP, not production-ready commercial software. Receipts are browser-generated print pages, not tax invoices; no GST calculation, sequential legally compliant invoice numbering, staff roles, subscription billing, automated backup configuration, audit trail or payment gateway is included. Logo URL must be publicly viewable over HTTPS. Validate tenant isolation with a second test owner before using real customer data.
