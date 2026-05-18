# Session: Initial Event Storming — Payments & Subscriptions

**Date:** 2026-05-17  
**Participants:** Kyle  
**Type:** Event Storming (Big Picture)

## Summary

We ran a first-pass Event Storming session focused on the subscription and payment lifecycle.

## Key Outcomes

- Identified Payments and Subscriptions as likely separate bounded contexts
- Captured major events: `PaymentCaptured`, `SubscriptionStarted`, `RenewalDue`, `PaymentFailed`
- Noted tension around "Billing Period" ownership

## Open Questions Captured

See `../open-questions.md`

## Next Steps

- Run Context Mapping session on the two contexts
- Create first Modeling Decision Records
- Decide on initial integration pattern
