# Security and Operations

## Sanitization performed for this repository copy

The workflow exports were processed before being placed in this repository:

- Removed n8n credential objects, including stored credential IDs and display names.
- Removed instance-specific metadata identifiers such as webhook IDs and instance IDs.
- Removed top-level workflow IDs/version IDs so the files can be imported as new copies.
- Replaced private self-hosted n8n form URLs and personal email addresses with placeholders.
- Replaced configured secret/token values with placeholders where identifiable.
- Replaced opaque instance-specific workflow/resource references where identifiable.

## Still required before publishing

Sanitization is best-effort and does not replace a manual security review. Inspect every JSON file and search for:

- API keys, bearer tokens, passwords, service-role keys, and OAuth secrets.
- Private URLs, webhook URLs, project references, file IDs, and internal hostnames.
- Employee phone numbers, names, email addresses, or customer information.
- Real chat content, execution payloads, and internal documents.
- Credential labels or node notes that reveal internal infrastructure.

## Operational recommendations

- Store secrets in n8n Credentials or a managed secret store.
- Use a Supabase key with the minimum permissions required by each workflow.
- Never expose a Supabase service-role key in a browser form or client-side code.
- Restrict webhook and form access; consider signed tokens or other authorization for reviewer links.
- Validate incoming webhook payloads and human-review submissions.
- Keep audit fields for reviewer, review timestamp, approval status, and reply status.
- Monitor scheduled workflows and failed executions.
- Use synthetic data in GitHub examples and screenshots.
- Rotate any secret that may have been committed or shared accidentally.

## Production caution

Do not activate the scheduled deduplication or knowledge-learning workflows until the related SQL routines have been tested on a backup or staging database. Confirm that the database-side operations are idempotent and that they do not delete or merge records unexpectedly.
