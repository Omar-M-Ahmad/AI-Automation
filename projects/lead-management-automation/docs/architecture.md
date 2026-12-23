# Workflow Architecture

## Overview

The Lead Management Automation workflow processes customer service requests through a sequence of automated steps.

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
   +------------------+------------------+
   |                  |                  |
   v                  v                  v
Web Development   AI Automation         Other
   |                  |                  |
   v                  v                  v
Priority: High    Priority: Normal   Priority: Low
   |                  |                  |
   +------------------+------------------+
                      |
                      v
                 Data Table
                      |
                      v
                  Telegram
```

## Processing Steps
1. Form Trigger

Collects customer information:
- Full Name
- Email
- Phone Number
- Requested Service
- Request Details

2. Switch Node
Routes each request according to the selected service.

3. Edit Fields Nodes
Assigns the following fields:
Service	lead_category	priority
Web Development	Web Development	High
AI Automation	AI Automation	Normal
Other	Other	Low

4. Data Table
Stores the processed lead in the leads table with the initial status New.

5. Telegram
Sends a notification after the lead is successfully inserted into the Data Table.

## Data Flow

Customer Form → Service Classification → Priority Assignment → Data Storage → Telegram Notification.
