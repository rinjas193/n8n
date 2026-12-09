# n8n Automation Portfolio

A collection of automation projects built with **n8n**, focused on applying workflow automation and AI to practical business processes.

This repository documents selected projects, their workflow designs, supporting documentation, screenshots, and sample data.

## Projects

| No. | Project | Description |
|---|---|---|
| 01 | [AI Automation Screening CV](./01.%20AI%20Automation%20Screening%20CV/) | Automates CV intake and screening, helping organize candidate information and support recruitment review. |
| 02 | [AI Automation WhatsApp Chatbot Internal Helpdesk](./02.%20AI%20Automation%20Whatsapp%20chatbot%20Internal%20Helpdesk/) | Provides an AI-assisted first response to internal helpdesk questions and supports escalation to a human reviewer when needed. |
| 03 | [Automation Confirmation Account Receivable](./03.%20Automation%20Confirmation%20Account%20Receivable/) | Automates parts of the accounts receivable confirmation process, including document preparation and approval-related steps. |
| 04 | [LinkedIn Automation Post](./04.%20Linkedin%20Automation%20Post/) | Supports the preparation and automation of LinkedIn content publishing. |

> Check that each link matches the exact folder name in the repository. Update a link if you rename a folder.

## About This Portfolio

The projects demonstrate how n8n can connect business applications, databases, AI services, and communication tools to reduce repetitive work and improve process consistency.

**Main areas**
- AI-powered workflow automation
- Finance & Accounting process automation
- Business process improvement
- Workflow integration and data handling
- Human-in-the-loop review and approval

## Technology Stack

Tools and services may vary by project. Examples include:

- **Workflow automation:** n8n
- **Database and backend:** Supabase
- **AI services:** Google Gemini and other supported AI model providers
- **Productivity and storage:** Google Sheets, Google Drive, Gmail
- **Business systems:** SAP ECC 6.0 and SAP S/4HANA (professional experience)
- **Programming and data formats:** JavaScript, JSON, SQL, CSV

Refer to each project README for the tools actually used in that implementation.

## Suggested Repository Structure

```text
n8n/
├── 01. AI Automation Screening CV/
├── 02. AI Automation Whatsapp chatbot Internal Helpdesk/
├── 03. Automation Confirmation Account Receivable/
├── 04. Linkedin Automation Post/
├── .gitignore
└── README.md
```

Each project folder may contain:
- `workflow/` — n8n workflow JSON exports
- `documentation/` — architecture, setup, and implementation notes
- `screenshots/` — workflow and execution screenshots
- `sample-data/` — synthetic or anonymized test data and table
- `README.md` — project-specific overview and instructions

Keep only the folders and files that actually exist in each project.

## How to Explore a Project

1. Open the project folder.
2. Read its `README.md` for the objective, workflow overview, prerequisites, and setup notes.
3. Review `documentation/` for architecture, configuration, and implementation details.
4. Review workflow JSON files in `workflow/`.
5. Check `screenshots/` for visual references.
6. Use `sample-data/` only as example or test data.

## Importing a Workflow into n8n

1. Open your n8n instance.
2. Create or open a workflow.
3. Select **Import from File** (or the equivalent option in your n8n version).
4. Choose the relevant `.json` workflow file.
5. Configure your own credentials and environment-specific settings.
6. Review node parameters, expressions, webhook URLs, database tables, and connected services.
7. Test with non-production data before activating the workflow.

Workflow exports should not be treated as including usable credentials. Configure your own credentials after importing.

## Security and Privacy

- Never commit API keys, access tokens, passwords, private keys, or production credentials.
- Use n8n credentials or environment variables for secrets.
- Replace private URLs, IDs, email addresses, phone numbers, and customer data before publishing examples.
- Use synthetic or anonymized data in `sample-data/`.
- Review workflow JSON files and screenshots before making the repository public.
- `.gitignore` helps prevent selected files from being committed; it does **not** remove secrets already committed to Git history.

## Disclaimer

This repository is a personal learning and project portfolio. Project examples are provided for demonstration and educational purposes. They may require configuration or adaptation before use in another environment. No production readiness, security, or compatibility guarantee is implied.

## Author

**AI Automation Engineer | Finance & Accounting | n8n Workflow Automation | Business Process Automation**

Combining Finance & Accounting experience with workflow automation to simplify repetitive processes and improve operational efficiency.

