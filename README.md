# DuoPlus seller notes (Go module)

Field notes from Ethan Zhang, a 25-year-old cross-border seller running six storefronts from one laptop. This module packages the Monday device-isolation checklist as plain Go documentation.

## What is inside

- `Checks` — the five checks we run every Monday: one profile per store, matching exit IP, stable time zone, slow first session, written ledger.
- `GuideURL()` — the seller starter workflow: https://www.duoplus.net/share/market
- `Count()` — number of checks.

## Why

Six second-hand phones meant six chargers, cracked screens and a weekly "unusual activity" prompt. Moving each storefront to its own cloud Android instance with a dedicated proxy removed the prompts and cut onboarding a new store to about twenty minutes.

Read the full notes in the package documentation, or at https://www.duoplus.net/share/market.

Hardware and private deployment notes: https://www.duoplus.io
