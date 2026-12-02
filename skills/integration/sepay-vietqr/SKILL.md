---
name: sepay-vietqr
description: "Implement SePay payment reconciliation and VietQR display using the merchant contract."
---

# sepay-vietqr

## Purpose and activation

Implement SePay payment reconciliation and VietQR display using the merchant contract. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Confirm provider documentation and account capabilities. Generate QR from server order amount and unique reference.
2. Match incoming provider transaction ID, order reference, account and amount. Reconcile unmatched or partial transfers for review.

## Security requirements

Verify provider authentication. Use transactions, unique event IDs and redacted audit records. Exercise sandbox or fixtures only.

## Acceptance and verification

- Test malformed, duplicate, mismatched and late transfers and verify ledger/order consistency.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
