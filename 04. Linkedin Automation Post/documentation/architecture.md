# Workflow Architecture

## Purpose
Publish scheduled LinkedIn posts from a Google Sheets content queue.

## Process
| Step | n8n node | Responsibility | Expected output |
|---|---|---|---|
| 1 | Schedule Trigger | Starts the workflow on its configured schedule | Execution starts |
| 2 | Google Sheets - Get Rows | Reads content rows from the publishing sheet | Candidate post rows |
| 3 | Filter READY and Due | Keeps rows whose status is `READY` and scheduled time is due | Eligible post rows |
| 4 | Google Drive - Download Image | Downloads the image identified by `image_file_id` | Binary image |
| 5 | LinkedIn - Create a Post | Publishes the caption and image | LinkedIn post reference/ID |
| 6 | Google Sheets - Update POSTED | Updates the source row after successful publishing | Status becomes `POSTED` |

## Data flow
Google Sheets -> Eligibility Filter -> Google Drive image download
-> LinkedIn publishing -> Google Sheets status update.

## Important implementation notes
- Use a stable unique `post_id` to identify the row to update.
- The filter should compare the scheduled date/time with the workflow execution time.
- Update a row to `POSTED` only after LinkedIn confirms successful publication.
- If publication fails, do not mark the row `POSTED`; record the error using the
  failure-handling design configured in the actual workflow.
- Confirm whether the actual workflow uses one combined `schedule_datetime`
  field or separate date/time fields, and map the filter accordingly.
