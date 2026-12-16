# Sawangtech uptime

Checks the six public product websites every 10 minutes with GitHub Actions (free for public repos).
Status only: it loads each public page and records the HTTP code. No sign-in, no customer data.

- Sites: `sites.txt` (one per line: `Name URL`). Add a line to watch another site.
- A run fails (red X) when any site is down after 3 tries. GitHub emails the repo owner about failed runs.
- Latest daily snapshot: `STATUS.md`. Every run's table is in the Actions tab.
- Pause: Actions tab → Uptime → "Disable workflow". Remove: delete this repo.
