# Payments Glossary

| Term              | Definition                                                                 | Examples                                      | Notes / Rationale                              |
|-------------------|----------------------------------------------------------------------------|-----------------------------------------------|------------------------------------------------|
| Payment           | A successfully captured transfer of funds from a customer to the merchant. | Credit card payment for an order              | Source of truth for financial events. See MDR-002. |
| Authorization     | Temporary hold on funds that has not yet been captured.                    | Pre-authorization for a hotel booking         | Not considered a Payment until captured.       |
| Refund            | Reversal of a previously captured Payment.                                 | Customer returns a defective product          | Does not reverse loyalty points.               |
| Payment Method    | The mechanism used to initiate a payment.                                  | Credit Card, Apple Pay, Bank Transfer         | Distinct from a saved Payment Instrument.      |
| Capture           | The act of finalizing an authorization into a real Payment.                | Capturing a pre-auth after goods ship         | Critical business event.                       |