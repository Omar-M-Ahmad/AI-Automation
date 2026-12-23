# Workflow Architecture

## Overview

The workflow processes customer service requests through an n8n form, classifies each request, assigns a priority, stores the lead, and sends a Telegram notification.

## Workflow Diagram

```text
Customer
   |
   v
n8n Form Trigger
   |
   v
Switch (Service Classification)
   |
   +----------------------+----------------------+------------------+
   |                      |                      |
   v                      v                      v
Web Development       AI Automation            Other
   |                      |                      |
   v                      v                      v
Priority: High        Priority: Normal         Priority: Low
   |                      |                      |
   +----------------------+----------------------+
                          |
                          v
                    Insert row
                    (leads table)
                          |
                          v
                 Telegram Notification
```

## Processing Steps

### 1. Form Trigger

Collects the following customer information:

- Full name
- Email
- Phone number
- Requested service
- Request details

### 2. Switch Node

Routes the request using an exact match against the selected service:

- `Web Development`
- `AI Automation`
- `Other`

### 3. Edit Fields Nodes

Each branch assigns `lead_category` and `priority`:

| Service | lead_category | priority |
|---|---|---|
| Web Development | Web Development | High |
| AI Automation | AI Automation | Normal |
| Other | Other | Low |

### 4. Data Table

The three branches converge on the **Insert row** node. It stores the customer details, category, priority, and initial status `New` in the `leads` table.

### 5. Telegram

The **Send a text message** node runs after a successful Data Table insertion and sends the lead details to the configured Telegram chat.

## Data Flow

Customer Form → Service Classification → Priority Assignment → Data Table Insert → Telegram Notification.

## Configuration Notes

The exported workflow uses placeholders for the Data Table ID and Telegram Chat ID. These must be replaced with values from the destination n8n instance after import.
