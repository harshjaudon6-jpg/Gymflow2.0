# GymFlow v1.5 setup

## Before deployment
- Keep the same Supabase project and owner login used by v1.2–v1.4.
- Make a backup/export of your data before updating any live app.
- Do not delete existing Supabase tables or users.

## Step 1 — Run the small database upgrade
1. Open Supabase Dashboard → SQL Editor → New query.
2. Open `upgrade_v1_5.sql` from this folder.
3. Copy all its SQL into the SQL Editor and click Run.
4. This adds only `phone` and `address` to `gyms` and adds two indexes. It does not drop or rewrite your records or policies.

## Step 2 — Add your existing Supabase config
1. Copy the working `config.js` from your currently deployed GymFlow folder into this v1.5 folder, replacing the placeholder.
2. It must contain your existing Supabase Project URL and Publishable key (or legacy anon/public key).
3. Never use a `sb_secret_...` or `service_role` key in browser code.

## Step 3 — Deploy all files
Upload the contents of this folder to the same HTTPS hosting project, replacing the old app files. Upload `index.html`, `config.js`, `manifest.json`, and `sw.js`. Keep the same site URL.

## Step 4 — Refresh the app cache
Open the deployed site in Chrome, sign out if needed, then refresh. If an installed home-screen shortcut still shows the old app, open the site in Chrome first and refresh; close and reopen the shortcut. The service-worker cache name has changed for v1.5.

## Step 5 — Test using test records
- Sign in.
- Add a test member, edit them, search and filter the member list.
- Mark attendance twice (the second attempt should be blocked).
- Record a test payment and print a receipt.
- Update gym phone/address.
- Export member, payment and attendance CSV files.
- Sign out and back in; confirm the records remain.

## Important notes and limitations
- Estimated dues are calculated as the member's current membership fee minus payments recorded for that member since their membership start date. This is a convenience estimate, not a formal invoice ledger; partial payments and overlapping memberships may need manual review.
- Revenue charts and dashboard totals use payment rows currently fetched by the app (up to 2,000 per data type).
- The app depends on Supabase RLS. Do not disable RLS. Test with a second owner account to verify cross-gym isolation before onboarding paying gyms.
- This MVP does not include staff roles, subscription billing, automated backup configuration, audit logs, payment gateway, or WhatsApp messaging. It has not been independently security-audited.
