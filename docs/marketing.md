# BillKaro — Marketing & Go-to-Market Strategy

## Where Indian Freelancers Hang Out

| Channel | Audience Size | Effort | Priority |
|---------|--------------|--------|----------|
| LinkedIn | Massive freelancer base | Medium | 🔴 High |
| Twitter/X | Tech freelancers, indie hackers | Low | 🔴 High |
| Reddit (r/IndiaInvestments, r/freelanceIndia) | Engaged, advice-seeking | Low | 🔴 High |
| Product Hunt | Global early adopters | Medium | 🟡 Medium |
| YouTube (Hindi) | Tier-2/3 freelancers | High | 🟡 Medium |
| IndieHackers | Builder community | Low | 🟡 Medium |
| WhatsApp Groups | Hyperlocal, hard to scale | Medium | 🟡 Medium |
| Facebook Groups | Freelancer communities | Low | 🟢 Low |
| Instagram | Creative freelancers | High | 🟢 Low |

---

## Content Strategy

Create genuinely helpful content that positions BillKaro as the authority on freelancer GST compliance:

### Blog Posts (SEO-First)
Target keywords: "GST invoice format freelancer India", "SAC code for freelancers", "GSTR-1 for freelancers", "GST registration freelancer India 2026"

1. "Complete Guide to GST for Indian Freelancers (2026)" — Rank for primary keyword
2. "16 Mandatory Fields in a GST Invoice — With Examples" — Long-tail, high intent
3. "What is SAC Code? Complete List for Freelancers" — BillKaro's unique angle
4. "GSTR-1 vs GSTR-3B: What Freelancers Need to Know"
5. "How to Handle TDS as a GST-Registered Freelancer"
6. "Zero-Rated Export Invoice: Guide for Freelancers with International Clients"

### YouTube (Hindi + English)
1. "GST Invoice Kaise Banaye? 60 Second Tutorial" — Primary demo video
2. "Freelancer GST Registration: Step by Step Guide 2026" — Awareness
3. "CGST vs SGST vs IGST: Simple Explanation for Freelancers" — Education
4. "SAC Code Kya Hota Hai? Freelancers Ke Liye Guide" — Hindi, tier-2 audience

### Twitter/LinkedIn (Viral Content)
- Thread: "I analyzed 1,000 freelancer invoices. Here are the 16 fields most people miss"
- Carousel: "5 GST Mistakes Every Indian Freelancer Makes (and how to fix them)"
- Post: "The ₹2,000/month CA bill most freelancers pay is 90% for this one task. I built a ₹499/month tool that does it in 60 seconds."
- Reel: Side-by-side comparison: Excel invoice (5 mins) vs BillKaro (60 secs)

---

## Built-In Viral Loop

Every freelancer who uses BillKaro sends invoices to **clients** — business decision-makers. The free tier includes a small footer on all invoices: **"Created with BillKaro.in"**

If a freelancer sends 10 invoices/month → 10 business owners see BillKaro's brand. That's free B2B marketing to potential business clients.

**Network effect:** BillKaro becomes the de-facto invoicing tool for freelancers → businesses start expecting BillKaro invoices → businesses ask their freelancers to use it.

---

## Launch Day Strategy

### 72 Hours Before Launch
- Post "building in public" teaser on Twitter + LinkedIn
- "I'm launching a GST invoicing tool for Indian freelancers on [date]. Getting early access spots ready."
- Collect 300+ waitlist emails via simple landing page
- Prepare Product Hunt listing (screenshots, demo GIF, tagline)

### Launch Day
Post simultaneously on:
1. **Product Hunt** — "BillKaro: GST Invoice in 60 Seconds for Indian Freelancers"
2. **LinkedIn** — Personal story + pain point + product demo
3. **Twitter/X** — Thread: "I built BillKaro in 6 weeks. Here's what I learned about Indian freelancer pain points."
4. **Reddit** — r/IndiaInvestments, r/freelanceIndia, r/SideProject
5. **IndieHackers** — "I launched a GST invoicing tool. First 50 users get lifetime Pro."

### First 50 Users Special Offer
"First 50 paying users get lifetime Pro access for a one-time ₹4,999 payment."

This creates urgency, gives you a cash injection, and locks in vocal early users who have skin in the game.

---

## Referral Program

**"Refer a friend, both get 1 month Pro free"**

- Unique referral link per user
- Tracked via Supabase (referral_code column in users table)
- Auto-applied when referred user upgrades
- Show referral dashboard: "You've referred 3 friends. You've earned 3 months free Pro."

This is the single highest-ROI growth mechanic for B2C Indian SaaS.

---

## CA Partnership Strategy (Month 3+)

CAs are **gatekeepers** to freelancer clients. A single CA with 50 freelancer clients is worth 50 Pro subscriptions.

**CA Partner Program:**
- CAs get 30% recurring commission for each client they bring
- White-label option: "Powered by BillKaro" with CA's branding
- CA dashboard: view all their clients' invoice statuses
- GSTR-1 export makes the CA's job easier (they'll recommend BillKaro)

Target: 20 CA partners × 50 clients each = 1,000 users from CA channel alone.

---

## 90-Day Launch Calendar

### Days 1–7: Validate
- Talk to 15–20 freelancers about their invoicing pain (LinkedIn DMs)
- Ask: "How do you handle GST invoicing today? What's your biggest frustration?"
- Create Notion landing page with "Join waitlist" form
- Target: 200+ waitlist signups

### Days 8–21: Build MVP
- Focus: auth → client profiles → invoice form → PDF → listing

### Days 22–35: Beta Test
- Invite 30–50 waitlist users for free beta access
- Watch session recordings via PostHog (free tier)
- Fix friction points in the invoice creation flow

### Days 36–50: Monetize
- Integrate Razorpay Subscriptions with UPI Autopay
- Build free-tier limits and paywalls

### Days 51–70: Launch
- Execute full launch strategy above
- Publish SEO blog post
- Upload YouTube tutorial (Hindi + English)
- Target: ₹25,000 MRR milestone

### Days 71–90: Optimize
- A/B test paywall copy
- Build GSTR-1 export (Business tier)
- Target: ₹55,000 MRR milestone (110 paid users)

---

## Key Metrics to Track (PostHog Dashboard)

| Metric | Target (Month 1) | Target (Month 3) |
|--------|-----------------|-----------------|
| Signups | 200 | 1,000 |
| Invoices created | 500 | 5,000 |
| Free → Pro conversion | 8% | 12% |
| MRR | ₹10,000 | ₹55,000 |
| Churn rate | <8% | <5% |
| NPS score | >40 | >50 |
| Avg invoices/user/month | 4 | 8 |
