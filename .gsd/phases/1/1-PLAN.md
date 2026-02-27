---
phase: 1
plan: 1
wave: 1
---

# Plan 1.1: Fix CSV Data Injection

## Objective
The current file upload for CSV ingestion uses `pandas` to read the CSV into a DataFrame in the FastAPI backend, assuming specific columns (`Date`, `Description`, `Amount`). However, it doesn't handle casing issues or missing columns gracefully, which causes 400 errors if the uploaded bank statement doesn't map exactly to those keys. Furthermore, it appears `file.read()` processes data, but then `analyze_transactions` is passed as a string array, and `uuid` IDs are assigned on backend instead of leveraging potential structured frontend IDs.

This plan aims to robustly parse the uploaded CSV, handle variable column names (e.g. `Amount` vs `amount`, `Date` vs `Timestamp`), and ensure the parsed transactions properly update the in-memory database and return cleanly to the `Financemanager` dashboard.

## Context
- .gsd/SPEC.md
- .gsd/ARCHITECTURE.md
- `backend/app/routers/transactions.py`
- `components/upload/FileDropzone.tsx`
- `app/import/page.tsx`

## Tasks

<task type="auto">
  <name>Enhance CSV column mapping in FastAPI backend</name>
  <files>backend/app/routers/transactions.py</files>
  <action>
    - Modify the `upload_transactions` function to dynamically map columns from the uploaded CSV.
    - Convert DataFrame column names to lowercase and strip whitespace to ensure matching (e.g., matching `Amount`, ` Amount `, or `amount` to a standardized `amount` key).
    - Map common bank statement column names (e.g., `date`, `timestamp`, `posted date` -> `date`; `description`, `memo`, `payee` -> `description`; `amount`, `value`, `transaction` -> `amount`).
    - If required columns cannot be mapped, raise a descriptive 400 error indicating *which* columns were found vs what was expected.
  </action>
  <verify>Upload a dummy CSV with slightly variant column names (e.g., `  Date `, `Memo`, ` Amount`) and assert it successfully parses and returns 200 OK.</verify>
  <done>Backend dynamically handles standard CSV banking formats without strict casing or exact literal matching.</done>
</task>

<task type="auto">
  <name>Ensure frontend properly renders parsed transactions</name>
  <files>app/import/page.tsx</files>
  <action>
    - Verify that `transactions` returned by the server match the `Transaction` type expected by `TransactionTable` (from `lib/types`).
    - Ensure error handling exists on the frontend to display backend 400 errors (e.g., if a completely invalid file is uploaded) to the user via a toast or inline error, rather than just silently failing and printing to console (as currently handled in `FileDropzone.tsx`).
  </action>
  <verify>Upload a dummy CSV and verify the `TransactionTable` populates correctly.</verify>
  <done>Frontend accurately tables the server response upon successful CSV upload.</done>
</task>

## Success Criteria
- [ ] A user can upload a generic bank CSV statement with messy column names.
- [ ] The backend parses, categorizes, and appends the transactions to `TRANSACTIONS_DB`.
- [ ] The frontend displays the newly uploaded transactions within the Data Import page table.
