# Decision Log

Every choice that affects more than one person is written here: what was decided, why, and when.
Status: `proposed` (default suggested in the development plan), `accepted`, or `changed`.

| No | Decision | Choice | Status | Date |
|---|---|---|---|---|
| 1 | Sell-screen preview endpoint | `POST /sales/preview` (read only) | proposed | |
| 2 | Which batches count against the monthly plan limit | PENDING, ACTIVE and RECALLED count; FAILED does not | proposed | |
| 3 | Organisation states | PENDING_ROLE, ACTIVE, INACTIVE | proposed | |
| 4 | Cookie and CORS between Vercel (frontend) and Render (backend) | Vercel rewrite so `/api` is same-origin | proposed | |
| 5 | Stripe | FakeProvider first; Stripe only if the week 11 gate passes and an account is possible | proposed | |
| 6 | Solidity version | Pin one exact 0.8.2x version in `contracts/foundry.toml` | proposed | |
| 7 | Package manager | npm workspaces | proposed | |
| 8 | Language of code and comments | English | proposed | |
| 9 | Supervisor approval for removing PWA, plans and payment | Written approval (email) before week 12 | proposed | |
| 10 | DRAP technical guidelines | Check in week 1; align the QR format if published | proposed | |
| 11 | Report details | "Data as of" time on reports, scan retention 90 days, Pakistan time | proposed | |

## Fixed design decisions (from the Development Documentation)

Custodial signing, expiry stored on-chain, metadata hash on-chain, sale recorded on-chain per pack, 80-bit random serials with only a hash stored,
asynchronous blockchain writes, Sepolia plus a local Anvil chain, non-upgradeable contract, alerts and reports calculated on request.
