# ⚡ AI Security Role Prep — Progress Tracker

Kanban-style progress tracker for AI security role preparation (March–April 2026).

## 🔗 Live Board

**[→ View Tracker](https://just-frame.github.io/ai-security-tracker/)**

## Structure

```
tracker/
├── index.html          # Single-page kanban board (no build step)
├── data/
│   └── tracker.json    # All milestone data (update this to change the board)
├── update.sh           # CLI helper to update card statuses
└── README.md
```

## How It Works

- **One HTML file** — no build step, no dependencies, no framework
- **One JSON file** — all milestone data lives in `data/tracker.json`
- **GitHub Pages** — auto-deploys on push to `main`
- **Mobile-friendly** — responsive design, swipeable columns

## Updating Progress

### Via CLI (recommended for Alt):
```bash
./update.sh w1-pytorch done
./update.sh w2-karpathy-3-4 in-progress
./update.sh w3-blog2-publish this-week
```

### Via direct JSON edit:
Change a card's `"status"` field in `data/tracker.json` to one of:
- `backlog` — not started
- `this-week` — planned for this week
- `in-progress` — actively working on
- `done` — completed

### Push changes:
```bash
git add data/tracker.json && git commit -m "update: [card-id] → done" && git push
```

## Features

- **Kanban view** — 4 columns (Backlog → This Week → In Progress → Done)
- **Timeline view** — week-by-week progress
- **Filters** — filter by role tag (CyberRL, Fellow, RedTeam, OpenAI)
- **Countdown** — days until April 13 application
- **Progress bar** — overall completion percentage
- **Stats** — done/in-progress/this-week/days-to-apply
- **Checkpoints** — March 15, March 29, April 13 markers

## Target Roles

| Tag | Role | Timeline |
|-----|------|----------|
| CyberRL | Anthropic Research Engineer, Cybersecurity RL | April 2026 |
| Fellow | Anthropic AI Security Fellow | ASAP (July cohort) |
| RedTeam | Anthropic Frontier Red Team | 12-18 months |
| OpenAI | OpenAI Offensive Security Engineer | 12-18 months |

## Design

- Cyberpunk terminal aesthetic (monospace, dark theme, neon accents)
- Zero dependencies — pure HTML/CSS/JS
- Auto-refreshes every 60 seconds
- Works offline after first load (data cached)
