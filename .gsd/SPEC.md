# SPEC.md — Project Specification

> **Status**: `FINALIZED`

## Vision
To significantly enhance the `Financemanager` app by streamlining the ingestion of financial data. This involves fixing the existing (but broken) CSV import functionality to ensure data flows correctly into the backend analytics engine, and introducing a new feature to connect bank accounts and credit cards directly to the dashboard.

## Goals
1. Identify and fix the bugs preventing the current "Import CSV" option from functioning properly.
2. Implement a new user interface and backend endpoints to support connecting bank accounts and credit cards (e.g., via a mocked or fully functional Plaid-like flow depending on technical constraints and user preferences).
3. Ensure all newly ingested data is properly normalized and accessible by the AI Advisor right out of the box.

## Non-Goals (Out of Scope)
- Building a full production-ready real bank integration if api keys/credentials are not available (in which case, we will focus on the UI flow, API structure, and mock backend integration).
- Complete overhaul of the core AI advisor features outside of ensuring it has access to the newly ingested CSV and bank data.

## Users
Individuals managing their personal finances who require a flexible and robust way to sync their transaction histories with the Financemanager dashboard.

## Constraints
- The solution must integrate tightly with the existing Next.js frontend (components, layout) and FastAPI backend (pandas, generative AI).
- Fixes to the CSV import must address the root cause, whether it's related to frontend `FormData` parsing, backend validation, or data persistence.

## Success Criteria
- [ ] The user can successfully upload a CSV file and see the data reflected accurately on the dashboard.
- [ ] Complete the UI and backend logic required for a user to navigate through a "Connect Bank/Credit Card" flow.
- [ ] All imported or connected account data correctly appears within the overall transaction history.
