# Lead Management Automation

![Lead Management Automation project overview](screenshots/project-overview.svg)

> The image above is an illustrative project overview, not a screenshot captured from a running n8n instance.

An n8n workflow that automates customer lead collection, classification, prioritization, storage, and Telegram notifications.

## Overview

The workflow receives customer service requests through an n8n form, classifies each lead based on the requested service, assigns a priority level, stores the information in an n8n Data Table, and sends a Telegram notification.

## Features

- Customer request collection through an n8n form.
- Automatic service classification.
- Priority assignment based on the selected service.
- Lead storage in an n8n Data Table.
- Telegram notification after the lead is stored.

## Priority Rules

| Requested Service | Category | Priority |
|---|---|---|
| Web Development | Web Development | High |
| AI Automation | AI Automation | Normal |
| Other | Other | Low |

## Workflow Components

1. **Form Trigger:** Collects the customer's name, email, phone number, requested service, and request details.
2. **Switch:** Routes the request according to the selected service.
3. **Edit Fields:** Assigns the lead category and priority in the matching branch.
4. **Data Table:** Inserts the lead into the `leads` table with status `New`.
5. **Telegram:** Sends a notification after the Data Table insertion succeeds.

## Data Collected

- Full name
- Email
- Phone number
- Requested service
- Request details
- Lead status
- Lead category
- Priority

## Requirements

- A running n8n instance with Data Tables available.
- A Data Table configured with the columns described in [the setup guide](docs/setup.md).
- Telegram bot credentials and a destination chat ID.

## Installation

1. Import `workflow.json` into n8n.
2. Open the **Insert row** node and select your own `leads` Data Table.
3. Open the **Send a text message** node and configure your Telegram credentials and Chat ID.
4. Test all three service options and verify the stored records and notifications.

See [Setup Guide](docs/setup.md) and [Workflow Architecture](docs/architecture.md).

## Project Structure

```text
lead-management-automation/
├── workflow.json
├── README.md
├── docs/
│   ├── architecture.md
│   └── setup.md
└── screenshots/
    └── project-overview.svg
```

## Screenshots

The repository currently includes an illustrative overview. Actual n8n editor and execution screenshots can be added here later.

## Security

The published workflow is a sanitized template. Credentials and instance-specific identifiers are not included. Configure your own credentials, Data Table reference, and Telegram Chat ID after importing it.
