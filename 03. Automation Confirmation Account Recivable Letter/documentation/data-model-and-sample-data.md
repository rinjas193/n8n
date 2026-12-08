# Data Model and Sample Data

The workflow references these logical data areas:
- AR aging / invoice records.
- Customer recipient master data.
- Sender master data.
- Confirmation letter history and status.
- Workflow error logs.

The sample files in `sample-data/` use synthetic names, email addresses, invoice references, and amounts. They are examples for understanding the expected input shape, not a guaranteed complete database schema.

## AR aging fields represented in the workflow

`customer_code`, `customer_name`, `invoice_no`, `posting_date`, `due_date`, `outstanding_amount`, `currency`, and `period_end`.

## Recipient master fields represented in the workflow

`customer_code`, `recipient_name`, `email`, and `is_active`.

## Sender master fields represented in the workflow

`display_name`, `email`, `role`, and `is_active`.

Validate actual column names and constraints against your Supabase database before importing data.
