# GymFlow v1.2 — Cloud database setup

## Before you start
Use the same Supabase project and owner login from v1.1. This release moves member, attendance and payment records to Supabase. It creates one gym per authenticated owner account.

## Step 1 — Run the database schema
1. Open https://supabase.com/dashboard and select your GymFlow project.
2. Open SQL Editor → New query.
3. Open `supabase_schema.sql` from this package.
4. Copy the complete SQL into the SQL Editor and click Run.
5. Confirm the tables `gyms`, `members`, `attendance`, and `payments` exist.

The SQL enables Row Level Security and policies that scope records to the signed-in gym owner. It also uses a composite foreign key to prevent an attendance/payment row from referencing a member belonging to another gym.

## Step 2 — Reuse your existing config
Copy your already configured v1.1 `config.js` into this folder, replacing the placeholder file. Keep the Project URL and anon/public key. Do not use a service_role key or database password.

## Step 3 — Deploy
Upload all files in this folder to your HTTPS static hosting location, replacing the v1.1 files. Then open the site, sign in using your existing owner account, and set your gym name in Settings.

## Step 4 — Test before real data
- Add a test member.
- Refresh the page; the member should still appear.
- Record a test payment and attendance.
- Sign out and sign back in.
- If possible, create a second test owner in Supabase Auth and verify they cannot see the first owner's gym or records.

## Security notes
- Never expose the service_role key.
- Do not disable RLS.
- Keep Supabase Auth email/password enabled.
- The owner is provisioned automatically with one gym on first sign-in.
- This MVP uses client-side Supabase access protected by RLS. Have the policies independently reviewed and test cross-tenant access before commercial use.
- This version does not yet include staff roles, subscriptions/billing, automated backups configuration, audit trails, WhatsApp, or payment gateway integration.
