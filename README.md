# 90ML BY A3

90 Days. One Life. Your Transformation.

## Current build

This repository now includes a responsive, static front-end experience in `index.html`:
- Six life pillars and a 90-day journey dashboard
- Daily planner and reflection journal
- Lounge preview
- Wallet UI with ₹9/day pricing and Razorpay payment-page link

## Deploy on Cloudflare Pages

Create or open a **Pages** project connected to this GitHub repository:
- Production branch: `main`
- Framework preset: `None`
- Build command: leave blank
- Build output directory: `/` (repository root; if the Cloudflare UI rejects this, use `.`)

Every commit to `main` should trigger a deployment. Check the deployment log and open the generated `.pages.dev` URL.

If the existing Cloudflare project is a **Worker** rather than **Pages**, do not assume this static site will automatically deploy there; create a Pages project or configure a static-assets Worker separately.

## Important: payment and account status

The current version is a **front-end prototype**. Profile, planner, reflections and Lounge preview are stored in the current browser only. They are not secure cloud accounts and do not sync between devices.

The Razorpay link opens the merchant payment page, but the app does not yet verify payments or credit a wallet. The ₹9 daily debit is **not active**. Do not grant paid access based on a screenshot or a client-side button click.

Before taking live payments or activating paid access, implement:
1. A server-side database and authenticated user accounts.
2. Razorpay order/payment verification and signed webhook handling.
3. An immutable wallet ledger with idempotent credits/debits.
4. Server-side daily billing and access checks, with clear user consent and cancellation/support flows.
5. Security, privacy, consumer-law and payment-regulatory review.

Never put Razorpay secret keys or webhook secrets in browser code.
