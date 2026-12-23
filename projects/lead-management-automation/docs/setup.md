# Setup Guide

## Prerequisites

- A running n8n instance.
- Access to n8n Data Tables.
- A Telegram bot (optional, for notifications).

## 1. Import Workflow

1. Open your n8n instance.
2. Import the `workflow.json` file.
3. Save the imported workflow.

## 2. Configure the Data Table

1. Create a Data Table named `leads`.
2. Add the following columns:

| Column | Type |
|---|---|
| fullName | String |
| email | String |
| phone | String |
| service | String |
| details | String |
| status | String |
| lead_category | String |
| priority | String |

3. Open the **Insert row** node.
4. Select your `leads` Data Table.
5. Verify the field mappings.

## 3. Configure Telegram

1. Open the **Send a text message** node.
2. Connect your Telegram credentials.
3. Enter your Telegram Chat ID.
4. Verify the notification message.

## 4. Test the Workflow

Submit a test request for each service:

- Web Development — expected priority: High.
- AI Automation — expected priority: Normal.
- Other — expected priority: Low.

Verify that each lead is stored and the Telegram notification is sent.

## 5. Activate

After successful testing, activate the workflow and use its production form URL.

## Important Notes

The exported workflow is a sanitized template.

You must configure your own Data Table reference, Telegram credentials, and Chat ID after importing it.
