# BillKaro 🧾
### GST Invoicing So Simple, Even Your CA Will Be Jealous

> A dead-simple GST invoicing web app built specifically for Indian freelancers — designers, developers, writers, consultants, YouTubers, and creators who earn over ₹20 lakh/year and are legally required to file GST.

---

## 🎯 What Is BillKaro?

BillKaro does **one thing perfectly**: help freelancers create GST-compliant invoices in under **60 seconds**, track payments, and generate CA-ready tax reports.

**The Problem:** 15 million+ Indian freelancers must comply with GST rules requiring 16 mandatory fields per invoice, correct SAC codes, monthly GSTR filing, and perfect ITR reconciliation. Most use Excel templates, pay CAs ₹2,000–5,000/month, or risk scrutiny notices.

**The Solution:** A beautiful, mobile-first PWA where freelancers select their service type, fill in client details, and get a perfect GST invoice in 60 seconds — with auto-filled SAC codes, tax calculations, and one-click PDF/WhatsApp sharing.

---

## 🚀 Quick Start (For Developers)

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/billkaro.git
cd billkaro

# Install dependencies
npm install

# Set up environment variables
cp .env.example .env.local
# Fill in your Supabase and Razorpay credentials

# Run development server
npm run dev
```

---

## 💡 Core Features

| Feature | Free | Pro (₹499/mo) | Business (₹999/mo) |
|---------|------|---------------|---------------------|
| Invoices/month | 5 | Unlimited | Unlimited |
| Clients | 1 | Unlimited | Unlimited |
| PDF Download | ✅ | ✅ | ✅ |
| WhatsApp Sharing | ✅ | ✅ | ✅ |
| Auto SAC Codes | ✅ | ✅ | ✅ |
| Smart CGST/SGST/IGST | ✅ | ✅ | ✅ |
| Payment Tracking | ❌ | ✅ | ✅ |
| UPI Payment Links | ❌ | ✅ | ✅ |
| Custom Branding/Logo | ❌ | ✅ | ✅ |
| Recurring Invoices | ❌ | ✅ | ✅ |
| GSTR-1 JSON Export | ❌ | ❌ | ✅ |
| TDS Tracker | ❌ | ❌ | ✅ |
| Multi-currency | ❌ | ❌ | ✅ |

---

## 🏗️ Tech Stack (Zero Budget)

| Layer | Tool | Cost |
|-------|------|------|
| Frontend | React + Vite (PWA) | Free |
| Backend/DB | Supabase | Free tier |
| Hosting | Vercel | Free tier |
| PDF Generation | react-pdf | Free |
| Payments | Razorpay Subscriptions | 2% per txn |
| Auth | Supabase Auth | Free |
| Analytics | PostHog | Free tier |
| Email | Resend | Free tier |

**Total infrastructure cost to launch: ₹500–800 (domain only)**

---

## 📁 Project Structure

```
billkaro/
├── README.md
├── docs/
│   ├── product-guide.md          # Full product vision & features
│   ├── database-schema.md        # Supabase table definitions
│   ├── build-plan.md             # 6-week development timeline
│   ├── competitive-analysis.md   # Market positioning
│   ├── monetization.md           # Pricing & revenue projections
│   ├── marketing.md              # Go-to-market strategy
│   └── tech-stack.md             # Zero-budget stack details
├── schema/
│   ├── schema.sql                # Full Supabase schema with RLS
│   └── seed.sql                  # SAC codes & sample data
├── src/
│   ├── components/               # Reusable UI components
│   ├── hooks/                    # Custom React hooks
│   ├── lib/                      # Supabase client, utilities
│   └── pages/                    # App pages/routes
└── public/                       # Static assets
```

---

## 📊 Revenue Targets

| Month | Paid Users | MRR |
|-------|-----------|-----|
| 1 | 20 | ₹9,980 |
| 3 | 110 | ₹54,890 |
| 6 | 400 | ₹1,99,600 |
| 12 | 700 | ₹3,49,300 |

---

## 📚 Documentation

- [Full Product Guide](docs/product-guide.md)
- [Database Schema](docs/database-schema.md)
- [6-Week Build Plan](docs/build-plan.md)
- [Competitive Analysis](docs/competitive-analysis.md)
- [Monetization & Revenue](docs/monetization.md)
- [Marketing Strategy](docs/marketing.md)
- [Tech Stack Details](docs/tech-stack.md)

---

## 🗺️ 90-Day Roadmap

- **Days 1–7:** Validate with 15–20 freelancer interviews, collect 200+ waitlist signups
- **Days 8–21:** Build MVP (auth → clients → invoice form → PDF → listing)
- **Days 22–35:** Beta test with 30–50 users, fix friction
- **Days 36–50:** Integrate Razorpay, implement paywalls
- **Days 51–70:** Launch on Product Hunt + LinkedIn + Reddit
- **Days 71–90:** Optimize, add GSTR-1 export, target ₹55K MRR

---

## 🤝 Contributing

This is a solo vibe-coded project. PRs and issues welcome once the MVP is live.

---

*Built for Indian freelancers. By an Indian developer. With ❤️ and a healthy fear of GST notices.*
