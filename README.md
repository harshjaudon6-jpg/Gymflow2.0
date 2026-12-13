# GymFlow MVP v1.6 — WhatsApp Messaging

Dark, mobile-friendly Supabase-backed gym management PWA. Retains the v1.5 features and adds WhatsApp click-to-chat drafts:
- Personalised membership renewal reminders from the member list and dashboard.
- Payment-due reminders from the dashboard.
- Welcome/general messages from the member list (choose the template in the composer).
- Payment confirmation messages from the payments list.
- Editable message preview before opening WhatsApp.

Messages are NOT sent automatically. GymFlow opens WhatsApp with a prefilled message; the gym owner reviews and taps Send. This uses the official wa.me click-to-chat link and does not require Meta API credentials or a database migration.

This is an MVP, not a production-audited SaaS. See SETUP.md.
