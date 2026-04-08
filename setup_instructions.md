# HARO Tool — Setup Instructions

This tool reads HARO email newsletters from Gmail, uses Claude AI to identify
opportunities for your clients, and posts recommendations to Slack automatically.

---

## Step 1 — Install Python Dependencies

Open a terminal in this folder and run:

```
pip install -r requirements.txt
```

---

## Step 2 — Configure Environment Variables

1. Copy `.env.example` to `.env`
2. Fill in the three values:

```
ANTHROPIC_API_KEY=sk-ant-...       ← from https://console.anthropic.com/
SLACK_BOT_TOKEN=xoxb-...           ← from Step 4 below
SLACK_CHANNEL=#haro-pitch-bot      ← the channel to post to
```

---

## Step 3 — Set Up Gmail Access

You need to allow the tool to read your Gmail inbox.

### 3a. Create a Google Cloud Project
1. Go to https://console.cloud.google.com/
2. Click **New Project** → name it "HARO Tool" → Create
3. In the left sidebar, go to **APIs & Services → Library**
4. Search for **Gmail API** → click it → click **Enable**

### 3b. Create OAuth Credentials
1. Go to **APIs & Services → Credentials**
2. Click **+ Create Credentials → OAuth client ID**
3. Application type: **Desktop app**
4. Name: "HARO Tool" → click **Create**
5. Click **Download JSON**
6. Rename the downloaded file to **`credentials.json`**
7. Place it in this folder (`HARO Tool/credentials.json`)

### 3c. First-Time Authentication
Run the tool once manually. A browser window will open asking you to sign in
with your Google account and grant access. After you approve, a `token.json`
file is created and future runs happen automatically without a browser.

```
python haro_tool.py
```

---

## Step 4 — Set Up Slack Bot

### 4a. Create a Slack App
1. Go to https://api.slack.com/apps
2. Click **Create New App → From scratch**
3. Name: "HARO Bot" → pick your workspace → Create
4. In the left sidebar, click **OAuth & Permissions**
5. Under **Scopes → Bot Token Scopes**, add: `chat:write`
6. Scroll up and click **Install to Workspace** → Allow
7. Copy the **Bot User OAuth Token** (starts with `xoxb-`)
8. Paste it into your `.env` file as `SLACK_BOT_TOKEN`

### 4b. Invite the Bot to Your Channel
In Slack, open `#haro-pitch-bot` and type:
```
/invite @HARO Bot
```

---

## Step 5 — Add Your Clients

Edit `clients.json` with your actual client roster. Each client should have:

```json
{
  "name": "Client Name",
  "type": "Video Game Publisher / Hardware Brand / Studio / etc.",
  "description": "1-2 sentences about who they are",
  "products": ["Product 1", "Product 2"],
  "expertise_topics": [
    "Topic they can speak to",
    "Another relevant topic"
  ],
  "spokesperson": "Name, Title",
  "notes": "Any special angles, recent launches, or topics to avoid"
}
```

The more detail you provide, the better Claude's matching will be.

---

## Step 6 — Test the Tool

Run manually to verify everything works:

```
python haro_tool.py
```

You should see output like:
```
[2026-03-31 09:00] HARO Tool starting...
  Loaded 8 client profiles.
  Gmail authenticated.
  Found 1 unread HARO email(s).
  Analyzing: HARO Digest - Morning Edition...
  Posted to #haro-pitch-bot and marked as read.
Done!
```

---

## Step 7 — Schedule Automatic Runs

HARO sends emails 3× per day: ~5:35 AM, ~12:35 PM, and ~5:35 PM Eastern.

### Option A — Windows Task Scheduler (Recommended)

Run the included PowerShell script **once** as Administrator to create scheduled tasks:

```
Right-click schedule_task.ps1 → Run with PowerShell
```

This creates three daily triggers matching HARO's send schedule.

### Option B — Manual Scheduling
Open Task Scheduler manually:
1. Create Task → Triggers: set 3 daily triggers
2. Action: `python "C:\Users\erics\OneDrive\Desktop\HARO Tool\haro_tool.py"`

---

## Troubleshooting

**"No new HARO emails found"**
- Check that HARO emails aren't being filtered/archived automatically in Gmail
- Verify the sender address in Gmail — search `from:haro@helpareporter.com`

**"credentials.json not found"**
- Download OAuth credentials from Google Cloud Console (Step 3b)

**Slack 404 error**
- Make sure the bot has been invited to the channel (`/invite @HARO Bot`)

**"ANTHROPIC_API_KEY not set"**
- Check your `.env` file is in the same folder as `haro_tool.py`
