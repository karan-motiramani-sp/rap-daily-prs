# RAP Daily Open PRs

Generate a **single list of all open GitHub PRs** for the **RAP (Refresh and Provisioning)** team (Jira project **ISCRP**) so you can review them every morning.

---

## Quick start (each morning)

From this project root (or pass a directory to write the report elsewhere):

```bash
# Write report to project root
bash scripts/rap-daily-prs.sh

# Or write to a specific folder
./scripts/rap-daily-prs.sh /path/to/output
```

**Output:** `RAP-daily-open-PRs.md` (in current dir or the folder you passed), with:

- Total count of open ISCRP PRs  
- Sections grouped by repo  
- Each PR as a link with number, title, and last updated date  

Open the markdown file in Cursor (or any editor) and use the links to review PRs.

---

## Requirements

- **GitHub CLI (`gh`)** installed: [https://cli.github.com/](https://cli.github.com/)
- **Authenticated:** run `gh auth login` once if you haven't.

---

## Run automatically when you log in (macOS)

**One-time setup:** from this project root run:

```bash
bash scripts/install-rap-daily-at-login.sh
```

(Or `chmod +x scripts/*.sh` then `./scripts/install-rap-daily-at-login.sh`.)

This installs a Launch Agent that runs the RAP daily PRs script **every time you log in**. The report is written to `RAP-daily-open-PRs.md` in this project (no window pops up).

- **To stop** running at login: `launchctl unload ~/Library/LaunchAgents/com.sailpoint.rap-daily-prs.plist`
- **Logs:** stdout → `/tmp/rap-daily-prs.log`, stderr → `/tmp/rap-daily-prs.err`

---

## Cursor: "RAP daily PRs" in chat

When you're in this project (or any repo), you can ask in Cursor chat:

- **"Show RAP daily PRs"** or **"RAP open PRs"** or **"Generate RAP daily PR list"**

and the AI will run the same logic and return the list. You can also run `./scripts/rap-daily-prs.sh` from this project to write the list to `RAP-daily-open-PRs.md`.
