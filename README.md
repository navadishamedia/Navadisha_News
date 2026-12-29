# Nava Disha Registration — upgraded foundation

This is an update of the supplied existing project, not a new website. It preserves the existing registration UI, reporter/referral fields, Razorpay checkout, admin approval flow, and configured Google Sheets ID (`1gRSouCQqy1Ndjd_2dDqDXi5fqL_5-afm6boWSh6NIFg`).

## Included in this ZIP

- Neon/PostgreSQL persistence when `DATABASE_URL` is configured; Vercel registration/payment endpoints refuse requests if the database URL is missing.
- Environment-controlled annual price (`ANNUAL_PRICE_PAISE`, default `10000` = ₹100) used by server-side order creation and verification; public price display reads `/api/config`.
- Razorpay checkout signature verification, server-side payment fetch, amount/currency/order checks, capture handling, and webhook signature verification.
- The existing Google Sheet is only updated after payment is verified **and** an admin approves/activates the subscriber; unpaid, failed, and rejected registrations are not appended to it.
- Neon schema for registrations, webhook event IDs, and referral commission records.
- Admin password is no longer accepted in a URL query string.

## Important: configure before deploying

1. Create a Neon project and copy its pooled PostgreSQL connection string.
2. In Vercel → Project → Settings → Environment Variables, add `DATABASE_URL` for Production (and Preview if needed). Redeploy.
3. Set `ANNUAL_PRICE_PAISE=10000` for ₹100. Do not change the amount until you intentionally decide the subscription price.
4. Configure `RAZORPAY_KEY_ID`, `RAZORPAY_KEY_SECRET`, `RAZORPAY_WEBHOOK_SECRET`, `ADMIN_PASSWORD`, and Google Sheets service-account credentials according to your existing deployment. Never commit secrets.
5. Set `TRACKING_SPREADSHEET_ID` to the existing sheet ID and `TRACKING_SHEET_TAB` to the exact existing tab name. Share that spreadsheet with the service-account email as Editor.
6. Test end-to-end in Razorpay Test Mode before accepting live payments.

## Local Windows setup

```cmd
npm install
copy .env.example .env
notepad .env
npm start
```

Open `http://localhost:3000`; admin is at `http://localhost:3000/admin`; health is at `http://localhost:3000/health`.

## Database notes

The app creates its core PostgreSQL tables on startup. `migrations/001_initial.sql` is also included for inspection/manual setup. Existing local JSON data is **not automatically migrated** to Neon; import it only after backing it up and confirming the target database is empty. Do not run a bulk migration against production blindly.

## Google Sheets safety

The app keeps the supplied spreadsheet ID in `.env.example`; verify the actual tab name in your deployed environment. It adds missing headers without deleting existing headers or rows. It updates/appends a row by Registration ID when an approved subscriber is synced. It does not intentionally modify the existing Nava Disha subscriber master or n8n workflows.

## Scope and go-live checks

This ZIP implements the persistent-storage/payment/sheet-safety foundation. It does **not yet provide a complete no-code dynamic form builder UI, automated notification delivery, full commission calculation/payout management, or a production-grade admin login/session system**. The commission table is a schema foundation only. These should be completed and tested before treating the requested all-in-one system as finished. Do not enable real payments until these remaining items and your existing Vercel/Neon/Sheets/Razorpay settings are verified.
