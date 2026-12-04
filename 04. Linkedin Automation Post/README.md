# LinkedIn Automation Post

An n8n automation that reads scheduled LinkedIn content from Google Sheets,
checks which posts are READY and due, downloads the associated image from
Google Drive, publishes the post to LinkedIn, and updates the spreadsheet.

## Workflow sequence
1. Schedule Trigger
2. Google Sheets - Get Rows
3. Filter READY and Due
4. Google Drive - Download Image
5. LinkedIn - Create a Post
6. Google Sheets - Update POSTED

## Repository structure
- `workflow/` - exported n8n workflow JSON
- `documentation/` - architecture, setup, data schema, and testing notes
- `sample-data/` - safe dummy content and spreadsheet template
- `screenshots/` - workflow and execution evidence


## Quick start
1. Copy `sample-data/LinkedIn_Content_Database_Template.xlsx` to your Google Drive.
2. Import or recreate the sheet in Google Sheets.
3. Upload demo images to Google Drive and replace the placeholder `image_file_id`
   values with the real file IDs.
4. Configure n8n credentials for Google Sheets, Google Drive, and LinkedIn.
5. Import the workflow JSON from `workflow/` and map the sheet columns.
6. Test with one dummy post before enabling the schedule.

## Important
This repository contains sample data only. Never commit API keys, access tokens,
OAuth credentials, private webhook URLs, customer data, or confidential company
content. The sample Google Drive file IDs are placeholders and must be replaced.
