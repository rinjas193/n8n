# Google Sheets Database Schema

The template uses a `Posts` worksheet. These are recommended fields for the
workflow shown in the project screenshot. Adjust names to match the columns
actually referenced by your n8n nodes.

| Column | Purpose | Example |
|---|---|---|
| `post_id` | Unique post identifier | `LI-POST-001` |
| `post_caption` | Text content to publish | `A practical lesson from process automation...` |
| `image_file_id` | Google Drive file ID for the image | `REPLACE_WITH_DRIVE_FILE_ID` |
| `schedule_date` | Planned publishing date | `2026-12-10` |
| `schedule_time` | Planned publishing time (24-hour) | `09:00` |
| `status` | Queue state | `READY` |
| `published_at` | Actual publication timestamp | blank until published |
| `linkedin_post_id` | LinkedIn post reference returned after publish | blank until published |
| `error_message` | Optional error detail for failed processing | blank unless failed |

## Status values
- `DRAFT` - content is being prepared; do not publish.
- `READY` - approved and waiting for its scheduled time.
- `POSTED` - successfully published.
- `FAILED` - publication attempt failed; review before retry.
- `PAUSED` - intentionally excluded from publishing.

## Filter rule (concept)
A row is eligible when:
- `status` equals `READY`; and
- its combined scheduled date/time is less than or equal to the current time.

The exact expression must match the field names and date/time format configured
in the actual n8n workflow. Do not assume this template's columns are already
mapped in your existing workflow.
