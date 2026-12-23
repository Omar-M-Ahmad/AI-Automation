# Setup Guide

## Prerequisites

- A running n8n instance with Data Tables available.
- A Telegram bot and destination chat ID (required for the included Telegram notification node).

## 1. Import the Workflow

1. Open your n8n instance.
2. Import `workflow.json`.
3. Save the imported workflow.

## 2. Configure the Data Table

Create or select a Data Table named `leads` with these columns:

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

Then open the **Insert row** node, select your own Data Table, and verify the field mappings.

## 3. Configure Telegram

1. Open the **Send a text message** node.
2. Connect your Telegram bot credentials.
3. Replace the `YOUR_TELEGRAM_CHAT_ID` placeholder with your destination chat ID.
4. Verify the notification message.

## 4. Test the Workflow

Submit one test request for each service:

- Web Development — expected priority: High.
- AI Automation — expected priority: Normal.
- Other — expected priority: Low.

For each test, verify that the lead is inserted into the Data Table and the Telegram message is sent.

## 5. Activate

After successful testing, activate the workflow and use the production form URL.

## Important Notes

The published JSON is a sanitized template. The Data Table ID and Telegram Chat ID are placeholders. Select your own Data Table and configure your own Telegram credentials after importing the workflow.
