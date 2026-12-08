# Workflow Architecture

## End-to-end flow

```mermaid
flowchart TD
    A[Schedule / Main Trigger] --> B[Set Reporting Quarter]
    B --> C[Retrieve AR Aging]
    C --> D[Prepare Customer Records]
    D --> E[Customer Eligibility Filter]
    E --> F[Build Confirmation Letter Data]
    F --> G[Populate Google Docs Template]
    G --> H[Approval Request]
    H --> I{Approved?}
    I -- Yes --> J[Export PDF and Validate]
    J --> K[Email Customer]
    K --> L[Update Status to SENT]
    I -- No --> M[Update Status to REJECTED]
    N[Excel Import Workflow] --> O[Normalize and Validate]
    O --> P[Upsert to Supabase]
    Q[Error Trigger] --> R[Prepare Error Log]
    R --> S[Insert Error Log]
    S --> T[Send Alert Email]
```

## Component responsibilities

- Main confirmation workflow coordinates the quarterly process and approval lifecycle.
- Customer filter subworkflow checks prior confirmation records for the fiscal year.
- Master import workflow ingests Excel workbooks from Google Drive and prepares Supabase upserts.
- Error logger receives n8n error-trigger payloads, stores structured details, and sends an alert.

## Key business rule visible in the customer filter

The customer filter treats `PENDING_APPROVAL`, `APPROVED`, and `SENT` as blocking statuses for the same fiscal year. Other statuses are not included in that blocking set, so those customers can be considered for reprocessing.
