# GymFlow v1.6 setup

## WhatsApp feature
This version uses WhatsApp click-to-chat. When the owner taps WhatsApp/Message/Remind, GymFlow opens the member's WhatsApp chat with a personalised draft. The owner must review and tap Send. It does not send messages automatically and does not use the WhatsApp Business Cloud API.

Phone number handling:
- 10-digit Indian mobile numbers are prefixed with 91.
- Numbers beginning with 0 followed by 10 digits are converted to 91 + the 10 digits.
- International numbers should be stored with their country calling code (for example +971...); plus signs and spaces are removed when opening WhatsApp.

## Deploy
1. Keep the same Supabase project and owner account.
2. No SQL migration is required for v1.6; the WhatsApp feature uses existing member phone, expiry, payment and gym profile data.
3. Copy your working `config.js` from the currently deployed GymFlow folder into this v1.6 folder, replacing the placeholder.
4. Upload all files from this folder to the same HTTPS hosting project, replacing the old app files: `index.html`, `config.js`, `manifest.json`, and `sw.js`.
5. Open the site in Chrome and refresh. If using a home-screen shortcut, open the site in Chrome first, refresh, then close and reopen the shortcut. The service-worker cache version has changed.

## Test
- Open Members and tap WhatsApp for a test member.
- Switch the message template and edit the preview.
- Tap Open WhatsApp chat; confirm the correct contact and message appear.
- Open Payments and test WhatsApp on a test payment to prepare a payment confirmation.
- On Dashboard, test the Message and Remind buttons for expiring members and estimated dues.

## Limitations and safety
- No bulk messaging, scheduled automation, automatic sending, delivery/read receipts, or WhatsApp Business API integration.
- Do not send unsolicited or repeated messages. Message members only where you have an appropriate basis/consent and respect opt-outs.
- Always verify the phone number and preview before sending.
- GymFlow still depends on Supabase Row Level Security. Verify tenant isolation with a second owner account before commercial use.
