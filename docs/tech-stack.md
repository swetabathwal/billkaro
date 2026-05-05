# BillKaro — Zero-Budget Tech Stack

## Core Principle: ₹0 Infrastructure Until ₹1 Lakh MRR

Every component below is genuinely free at the scale you'll operate for the first 6–12 months. The only cost is your domain name (₹500–800/year).

---

## Full Stack Breakdown

### Frontend
| Tool | Version | Purpose | Cost |
|------|---------|---------|------|
| React | 18+ | UI framework | Free |
| Vite | 5+ | Build tool (fast HMR) | Free |
| TypeScript | 5+ | Type safety | Free |
| Tailwind CSS | 3+ | Styling | Free |
| shadcn/ui | Latest | UI components | Free |
| react-router-dom | v6 | Client-side routing | Free |
| react-hook-form | v7 | Form management | Free |
| Zustand | v4 | Global state management | Free |
| react-pdf | v7 | PDF generation in browser | Free |
| vite-plugin-pwa | Latest | PWA / Service Worker | Free |
| date-fns | v3 | Date utilities | Free |
| recharts | Latest | Dashboard charts | Free |
| qrcode.react | Latest | UPI QR code generation | Free |

### Backend / Database
| Tool | Free Tier Limits | Purpose |
|------|-----------------|---------|
| Supabase | 500MB DB, 1GB storage, 50K MAU, 2M edge fn calls | Database + Auth + Storage + Edge Functions |

**Supabase Free Tier is sufficient for:** First 5,000–10,000 users, all edge functions, real-time webhooks, file storage for PDFs.

### Hosting
| Tool | Free Tier Limits | Purpose |
|------|-----------------|---------|
| Vercel | Unlimited deployments, 100GB bandwidth | Frontend hosting + serverless functions |

### Payments
| Tool | Cost | Purpose |
|------|------|---------|
| Razorpay | 2% per transaction | Subscription billing + UPI payment links |
| No monthly fee | | |

### Analytics & Monitoring
| Tool | Free Tier | Purpose |
|------|-----------|---------|
| PostHog | 1M events/month | User analytics, session recording, feature flags |
| Sentry | 5K errors/month | Error tracking |
| Vercel Analytics | Built-in | Performance monitoring |

### Email
| Tool | Free Tier | Purpose |
|------|-----------|---------|
| Resend | 3,000 emails/month | Transactional email (invoice delivery, OTP) |

### Domain
| Provider | Cost |
|----------|------|
| Namecheap / GoDaddy | ₹500–800/year for `billkaro.in` |

**Total monthly cost to operate: ₹0 (excluding domain amortized at ~₹65/month)**

---

## Architecture Overview

```
User Browser (PWA)
       │
       ▼
  Vercel CDN
  (React + Vite)
       │
       ├──► Supabase (PostgreSQL + RLS)
       │         ├── Auth (Email + Google OAuth)
       │         ├── Database (invoices, clients, users)
       │         ├── Storage (invoice PDFs, logos)
       │         └── Edge Functions (cron jobs, webhooks)
       │
       ├──► Razorpay API
       │         ├── Subscriptions (Pro/Business billing)
       │         └── Payment Links (UPI QR on invoices)
       │
       └──► Resend API
                 └── Transactional emails
```

---

## Supabase Setup Checklist

```bash
# 1. Create project at supabase.com
# 2. Run schema.sql in SQL Editor
# 3. Run seed.sql in SQL Editor
# 4. Enable Google OAuth in Authentication > Providers
# 5. Set up Storage bucket: "invoices" (private) and "logos" (public)
# 6. Copy URL and anon key to .env.local
```

### Row Level Security
All tables have RLS enabled. Users can only access their own data. The `sac_codes` table is publicly readable (reference data).

### Storage Buckets
- `invoices/` — Private bucket, invoice PDFs stored as `{user_id}/{invoice_id}.pdf`
- `logos/` — Public bucket, company logos stored as `{user_id}/logo.{ext}`

---

## PWA Configuration

```json
// public/manifest.json
{
  "name": "BillKaro",
  "short_name": "BillKaro",
  "description": "GST Invoice in 60 Seconds",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#ffffff",
  "theme_color": "#2563EB",
  "icons": [
    { "src": "/icon-192.png", "sizes": "192x192", "type": "image/png" },
    { "src": "/icon-512.png", "sizes": "512x512", "type": "image/png" },
    { "src": "/icon-512.png", "sizes": "512x512", "type": "image/png", "purpose": "maskable" }
  ]
}
```

**Offline capability:** Cache invoice list, client list, and SAC codes locally. Users can browse existing invoices without internet. Invoice creation requires internet (Supabase write).

---

## Supabase Edge Functions

### 1. `razorpay-webhook`
```typescript
// Handle payment success → mark invoice as paid
Deno.serve(async (req) => {
  const body = await req.text();
  const signature = req.headers.get('x-razorpay-signature');
  
  // Verify webhook signature
  // Update invoice status to 'paid'
  // Send WhatsApp confirmation
});
```

### 2. `cron-overdue-invoices`
```typescript
// Runs daily at 9 AM IST via pg_cron
// Finds invoices where due_date < today AND status = 'sent'
// Updates status to 'overdue'
// Sends WhatsApp reminders (if enabled)
```

### 3. `generate-gstr1`
```typescript
// Business tier only
// Aggregates monthly invoices into GSTR-1 JSON format
// Returns downloadable JSON file
```

---

## Scaling Path

| Stage | Users | Action |
|-------|-------|--------|
| Launch | 0–1,000 | Supabase free tier, Vercel free |
| Growth | 1,000–10,000 | Upgrade Supabase to Pro (~$25/month) |
| Scale | 10,000+ | Supabase Pro, Vercel Pro, CDN for PDFs |
| Mature | 50,000+ | Consider moving to dedicated PostgreSQL |

The free tier handles you comfortably until ₹2–3 lakh MRR. By then, paying ₹2,000/month for Supabase Pro is trivial.
