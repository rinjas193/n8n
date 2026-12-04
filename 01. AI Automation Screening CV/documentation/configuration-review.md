# Configuration Review Before Production

The following items are visible in the supplied workflow JSON and should be
checked before using the workflow in production or publishing the export.

## 1\. AI output key casing

* The AI Agent system prompt requests `score`, `alasan\_diterima`, and
`alasan\_tidak\_diterima` (lowercase in the prompt).
* The Structured Output Parser example defines `Score`,
`Alasan\_diterima`, and `Alasan\_tidak\_diterima` (capitalized).
* The IF node reads `output.Score`.
* The Supabase save nodes attempt to read both `output.Score` and
`output.score`, and the rationale keys with capitalized spelling.

Choose one consistent schema across the system prompt, parser, IF condition,
and Supabase mappings. The current export contains this inconsistency.

## 2\. Rejected Gmail recipient

The `Send a message1` node has a literal `sendTo` value configured as
`\[EMAIL ADDRESS]`, while the Accepted email node uses the applicant's
`Alamat E-Mail` field. Confirm whether the Rejected message should go to the
applicant or an internal mailbox, and change it accordingly.

## 3\. Form field required settings

The form JSON marks some fields as required and others as optional. In
particular, `Posisi yang dilamar` and `Lama Pengalaman bekerja` are not marked
required in the supplied JSON, although the AI prompt uses them. Decide whether
they should be required or handle missing values explicitly.

## 4\. Supabase configuration

The supplied export contains placeholder database URLs, API keys, and
Authorization values. Replace them securely in n8n. Confirm table names,
column names, REST endpoint paths, and permissions.

## 5\. Google Drive folder

The upload node contains a configured folder ID. Confirm it is the intended
destination and that the connected Google Drive account can write to it.

## 6\. Candidate privacy and screening fairness

The form collects NIK KTP, birth information, address, religion, gender,
email, and phone number. The AI system prompt instructs the model not to use
personal attributes unrelated to job requirements in screening. Keep those
attributes out of the model's evaluation inputs and limit access to personal
data. Use only synthetic data in public repository examples.

## 7\. Workflow export metadata

Review webhook IDs, instance metadata, private folder references, and credential
references before making the repository public. Never publish actual secrets.

