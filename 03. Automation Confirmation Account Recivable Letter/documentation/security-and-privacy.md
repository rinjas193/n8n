# Security and Privacy

## Sanitization performed in this portfolio copy

- Removed n8n credential objects from exported workflow nodes.
- Removed webhook IDs and instance-specific metadata.
- Removed workflow-level internal IDs and version IDs.
- Replaced private Supabase project URL and API-key values with placeholders where present.
- Replaced private n8n webhook hostname/path with placeholders.
- Replaced identified personal/company email addresses with example addresses.
- Replaced Google Drive source-folder and signature/stamp file IDs with placeholders.
- Replaced the main workflow's linked subworkflow ID with a placeholder that must be reselected after import.

## Still required before public release

- Review every workflow JSON and screenshot manually.
- Check execution payloads, pinned data, sample files, notes, and HTML email templates.
- Remove real customer identifiers, invoice numbers, balances, addresses, and recipient lists.
- Ensure no API keys, OAuth tokens, service-role keys, approval tokens, or private execution URLs remain.
- Rotate any credential that was previously committed publicly.

`.gitignore` does not remove secrets already committed to Git history. If a secret was exposed, revoke/rotate it and clean the repository history as appropriate.
