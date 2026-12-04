# Setup Guide

## 1. Prepare the content database
1. Upload `sample-data/LinkedIn_Content_Database_Template.xlsx` to Google Drive.
2. Open it with Google Sheets or import the CSV template.
3. Use the `Posts` sheet as the publishing queue.
4. Replace all placeholder image IDs with actual Google Drive file IDs.
5. Keep sample rows clearly marked as demo content until testing is complete.

## 2. Prepare images
1. Upload approved images to a dedicated Google Drive folder.
2. Grant the Google account used by n8n access to those files.
3. Copy each Drive file ID into the matching `image_file_id` cell.
4. Verify the file is downloadable by the n8n Google Drive credential.

## 3. Configure n8n
- Connect the Schedule Trigger to your intended publishing cadence.
- Configure Google Sheets to read the `Posts` worksheet.
- Map the filter to the actual status and schedule columns.
- Configure Google Drive to download the file referenced by `image_file_id`.
- Configure LinkedIn Create a Post with the correct account and media input.
- Configure the final Google Sheets node to update the correct row using `post_id`
  or the Google Sheets row identifier.

## 4. Safe test procedure
1. Start with one test row and a non-sensitive caption.
2. Set its status to `READY` and its schedule to a time that is due.
3. Verify that the filter returns only the intended row.
4. Verify the image downloads successfully.
5. Publish only to an account/page you are authorized to manage.
6. Confirm the LinkedIn post exists.
7. Confirm the matching spreadsheet row changes to `POSTED`.

## 5. Before production
- Check LinkedIn API/product permissions and account authorization.
- Avoid duplicate publication if an execution is retried.
- Add error logging/notification if the production workflow needs it.
- Do not store credentials in this repository.
