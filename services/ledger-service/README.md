# CloudPay Pro - Ledger Service

The ledger service is the accounting engine of CloudPay Pro.

It provides double-entry bookkeeping and maintains immutable financial accounting records.

## Responsibilities

The ledger service is responsible for:

- Ledger account management
- Journal entries
- Debit entries
- Credit entries
- Double-entry validation
- Ledger transaction recording
- Transaction idempotency
- Accounting history
- Ledger account history

## Architecture

```text
Payment Service
       |
       v
Transaction Service
       |
       v
Ledger Service
       |
       +------------------+
       |                  |
       v                  v
Ledger Accounts      Ledger Entries
