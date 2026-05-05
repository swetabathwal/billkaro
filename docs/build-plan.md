# BillKaro — 6-Week Build Plan

## Overview

BillKaro can be built in **4–6 weeks** as a solo vibe-coding project. The stack is: React + Vite (PWA) on the frontend, Supabase for database/auth/storage, Vercel for hosting, Razorpay for payments. Zero backend servers to manage.

---

## Week 1–2: Core MVP

### Infrastructure Setup (Day 1–2)
- [ ] Create Supabase project
- [ ] Run `schema.sql` and `seed.sql` in Supabase SQL editor
- [ ] Set up Vercel project connected to GitHub repo
- [ ] Create React + Vite project with TypeScript
- [ ] Configure PWA (vite-plugin-pwa, service worker, manifest.json)
- [ ] Set up environment variables (.env.local)
- [ ] Install core dependencies: `@supabase/supabase-js`, `react-pdf`, `react-router-dom`, `zustand`

### Authentication (Day 2–3)
- [ ] Supabase Auth: Email + Google OAuth
- [ ] Sign up → creates user profile in `users` table (via database trigger)
- [ ] Onboarding wizard: collect GSTIN, state, business name, UPI ID
- [ ] GSTIN validation (regex + state code extraction)
- [ ] Protected routes

### Client Management (Day 4–5)
- [ ] Add client form: name, GSTIN, state, email, phone
- [ ] Auto-fill state from client GSTIN (extract 2-digit state code)
- [ ] Client list page with search
- [ ] Edit/archive clients
- [ ] GSTIN lookup/validation UI

### Invoice Creation (Day 6–10)
- [ ] Invoice form: client selector, service type dropdown, amount
- [ ] SAC code auto-fill when service type selected (query `sac_codes` table)
- [ ] GST auto-calculation logic:
  - If `user.state_code === client.state_code` → CGST 9% + SGST 9%
  - If different states → IGST 18%
  - If `client.country !== 'India'` → Zero-rated / IGST with LUT
- [ ] Line items support (multiple services on one invoice)
- [ ] Invoice number auto-generation (`generate_invoice_number()` function)
- [ ] Invoice preview (real-time)
- [ ] Save as draft

### PDF Generation (Day 9–10)
- [ ] React-PDF component with all 16 mandatory GST fields
- [ ] Clean, professional invoice template
- [ ] Company logo rendering
- [ ] Tax breakdown table (CGST/SGST or IGST)
- [ ] Amount in words (Indian format: "Rupees Fifty Thousand Only")
- [ ] QR code for UPI payment
- [ ] Store PDF in Supabase Storage

### Invoice Listing (Day 10)
- [ ] Invoice list with status badges (Draft, Sent, Paid, Overdue)
- [ ] Sequential invoice numbering across years
- [ ] Filter by status, client, date range

---

## Week 3–4: Smart Features

### Payment Tracking (Day 11–12)
- [ ] Mark invoice as Paid/Partially Paid
- [ ] Record payment mode (UPI, bank, cash, cheque) and reference
- [ ] Dashboard: total billed, collected, outstanding, GST liability
- [ ] Monthly revenue chart

### WhatsApp Sharing (Day 13)
- [ ] Generate shareable invoice PDF URL (Supabase Storage public URL)
- [ ] WhatsApp share button: `https://wa.me/{phone}?text=Invoice%20{number}%20for%20₹{amount}%0A{pdf_url}`
- [ ] Pre-filled message with client name, invoice number, amount, payment link

### UPI Payment Links (Day 14–15)
- [ ] Razorpay Payment Links API integration
- [ ] Generate UPI payment link per invoice
- [ ] Embed UPI QR code in PDF
- [ ] Webhook to auto-mark invoice as paid when payment received

### Recurring Invoices (Day 16)
- [ ] Mark invoice as recurring (monthly/quarterly/yearly)
- [ ] Auto-generate next invoice on due date (Supabase Edge Function cron)
- [ ] Recurring invoice dashboard

### Payment Reminders (Day 17)
- [ ] Overdue detection (status = 'sent' AND due_date < today)
- [ ] WhatsApp reminder: `wa.me` link with reminder message
- [ ] Track reminder count and last sent timestamp
- [ ] "Remind" button on overdue invoices

### Monthly GST Summary (Day 18)
- [ ] Total CGST collected this month
- [ ] Total SGST collected this month
- [ ] Total IGST collected this month
- [ ] Total TDS deducted by clients
- [ ] Net GST payable = Total GST collected - Input tax credit (basic)

### PWA Optimization (Day 19–20)
- [ ] Service worker for offline access
- [ ] Cache invoice list for offline viewing
- [ ] Install prompt ("Add to home screen")
- [ ] Push notifications for payment received (Supabase Realtime)

---

## Week 5–6: Monetize & Launch

### Subscription System (Day 21–23)
- [ ] Razorpay Subscriptions API integration
- [ ] UPI Autopay for monthly billing
- [ ] Free tier enforcement: max 5 invoices/month, 1 client
- [ ] Paywall triggers: modal when limit hit ("Upgrade to Pro")
- [ ] Subscription management page (upgrade/downgrade/cancel)
- [ ] Webhook for subscription events (activated, charged, failed, cancelled)

### Pro Features (Day 24)
- [ ] Custom branding: logo upload, brand colors, custom footer
- [ ] Invoice PDF updates to use custom branding
- [ ] Remove "Created with BillKaro.in" watermark

### Business Tier: GSTR-1 Export (Day 25–26)
- [ ] Generate GSTR-1 JSON structure:
  ```json
  {
    "b2b": [...],   // B2B invoices (GSTIN clients)
    "b2cs": [...],  // B2C small (< ₹2.5 lakh)
    "hsn": [...],   // HSN/SAC summary
    "docs": {...}   // Document summary
  }
  ```
- [ ] Download as .json for GST portal upload
- [ ] Or export as CA-ready Excel report

### Business Tier: TDS Tracker (Day 27)
- [ ] Mark invoices with TDS deducted
- [ ] TDS reconciliation: invoices raised vs. Form 26AS amounts
- [ ] Alert when GSTR-3B vs ITR mismatch detected

### Business Tier: Multi-Currency (Day 28)
- [ ] USD, EUR, GBP, AED invoice support
- [ ] Exchange rate input (manual or auto via fixer.io free API)
- [ ] Zero-rated export invoice template
- [ ] LUT number field for export invoices

### Landing Page (Day 29–30)
- [ ] Hero: "GST Invoice in 60 Seconds"
- [ ] Demo video / animated screenshot
- [ ] Pricing table (Free / Pro / Business)
- [ ] Testimonials (collect from beta users)
- [ ] FAQ section (GST compliance questions)
- [ ] SEO meta tags (target: "gst invoice app india freelancer")

### Launch (Day 30)
- [ ] Product Hunt listing preparation
- [ ] LinkedIn post (build-in-public story)
- [ ] Twitter/X thread
- [ ] Reddit posts: r/IndiaInvestments, r/freelanceIndia, r/digitalnomad
- [ ] First 50 users get lifetime Pro access

---

## Environment Variables

```env
# .env.local
VITE_SUPABASE_URL=https://xxxxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGci...
VITE_RAZORPAY_KEY_ID=rzp_live_xxxxx

# Server-side only (Supabase Edge Functions)
SUPABASE_SERVICE_ROLE_KEY=eyJhbGci...
RAZORPAY_KEY_SECRET=xxxxx
RAZORPAY_WEBHOOK_SECRET=xxxxx
```

---

## Key Technical Decisions

| Decision | Choice | Reason |
|----------|--------|--------|
| State management | Zustand | Lightweight, no boilerplate |
| PDF generation | react-pdf | Works in browser, no server needed |
| Forms | react-hook-form | Best DX, great validation |
| UI components | shadcn/ui | Free, customizable, accessible |
| Styling | Tailwind CSS | Fastest to build |
| Date handling | date-fns | Lightweight, tree-shakeable |
| Routing | React Router v6 | Standard choice |
| Testing | Vitest + Testing Library | Vite-native |

---

## Supabase Edge Functions Needed

1. **generate-pdf** — Server-side PDF generation with Puppeteer (if react-pdf not enough)
2. **send-whatsapp** — WhatsApp Business API integration (for automated reminders)
3. **razorpay-webhook** — Handle payment success/failure events
4. **subscription-webhook** — Handle Razorpay subscription events
5. **cron-overdue** — Daily job to flag overdue invoices and send reminders
6. **cron-recurring** — Monthly job to auto-generate recurring invoices
