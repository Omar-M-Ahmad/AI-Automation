# Lead Management Automation

An n8n workflow that automates customer lead collection, classification, prioritization, storage, and Telegram notifications.

## Overview

This workflow receives customer service requests through an n8n form, classifies each lead based on the requested service, assigns a priority level, stores the information in an n8n Data Table, and sends a Telegram notification.

## Features

- Customer request collection through an n8n form.
- Automatic service classification.
- Dynamic priority assignment.
- Lead storage in an n8n Data Table.
- Telegram notifications.

## Priority Rules

| Requested Service | Priority |
|---|---|
| Web Development | High |
| AI Automation | Normal |
| Other | Low |

## Workflow Components

1. **Form Trigger:** Collects customer information.
2. **Switch:** Routes requests based on the selected service.
3. **Edit Fields:** Assigns the lead category and priority.
4. **Data Table:** Stores the lead information.
5. **Telegram:** Sends a notification after storing the lead.

## Data Collected

- Full Name
- Email
- Phone Number
- Requested Service
- Request Details
- Lead Status
- Lead Category
- Priority

## Requirements

- An active n8n instance.
- An n8n Data Table named `leads`.
- Telegram bot credentials.

## Installation

1. Import `workflow.json` into n8n.
2. Configure the Data Table node.
3. Connect your Telegram credentials.
4. Set your Telegram Chat ID.
5. Test the workflow using all three service options.

## Project Structure

```text
lead-management-automation/
├── workflow.json
├── README.md
├── docs/
└── screenshots/
```

## Screenshots

Screenshots of the workflow and its execution will be added here.

## Security

This workflow export is a sanitized template. Configure your own credentials and environment-specific identifiers after importing it.
