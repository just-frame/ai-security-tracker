#!/bin/bash
# Usage: ./update.sh <card-id> <new-status>
# Example: ./update.sh w1-pytorch done
# Example: ./update.sh w2-karpathy-3-4 in-progress
# Statuses: backlog, this-week, in-progress, done

TRACKER_DIR="$(cd "$(dirname "$0")" && pwd)"
JSON="$TRACKER_DIR/data/tracker.json"

if [ $# -lt 2 ]; then
  echo "Usage: $0 <card-id> <new-status>"
  echo "  card-id: e.g. w1-pytorch, w3-blog2-publish"
  echo "  status:  backlog | this-week | in-progress | done"
  echo ""
  echo "Available cards:"
  python3 -c "
import json
with open('$JSON') as f:
    data = json.load(f)
for c in data['cards']:
    print(f\"  {c['id']:30s} [{c['status']:12s}] {c['title']}\")
"
  exit 1
fi

CARD_ID="$1"
NEW_STATUS="$2"

# Validate status
if [[ ! "$NEW_STATUS" =~ ^(backlog|this-week|in-progress|done)$ ]]; then
  echo "Error: Invalid status '$NEW_STATUS'"
  echo "Valid: backlog, this-week, in-progress, done"
  exit 1
fi

# Update JSON
python3 << PYEOF
import json
from datetime import datetime

with open("$JSON") as f:
    data = json.load(f)

found = False
for card in data["cards"]:
    if card["id"] == "$CARD_ID":
        old = card["status"]
        card["status"] = "$NEW_STATUS"
        data["lastUpdated"] = datetime.now().astimezone().isoformat()
        found = True
        print(f"✅ {card['title']}")
        print(f"   {old} → $NEW_STATUS")
        break

if not found:
    print(f"❌ Card '$CARD_ID' not found")
    exit(1)

with open("$JSON", "w") as f:
    json.dump(data, f, indent=2)
    f.write("\n")

print(f"   Updated: {data['lastUpdated']}")
PYEOF
