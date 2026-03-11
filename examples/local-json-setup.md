# Local JSON Storage Setup (Zero Dependencies)

The simplest way to get started with AEP. No external services needed.

## How It Works

Candidates are stored in a JSON file in your agent's workspace directory. The agent reads and writes to this file using its built-in file tools.

## Setup

### 1. Create the candidates file

```bash
echo '{"candidates":[],"metadata":{"last_scan":null,"total_scans":0,"next_evo_id":1}}' > /path/to/.openclaw/workspace/evolution-candidates.json
```

Or run the setup script:

```bash
bash scripts/setup.sh
```

### 2. Add instructions to your SOUL.md

Append this to the storage section of your evolution protocol:

```markdown
## Storage: Local JSON

Candidate database: `workspace/evolution-candidates.json`

### Writing a new candidate
Read the file, append to the `candidates` array, increment `metadata.next_evo_id`, update `metadata.last_scan`, then write back.

### Updating a candidate
Read the file, find the candidate by `id`, update fields, write back.

### Querying candidates
Read the file and filter the `candidates` array by status, score, or other fields.
```

## File Structure

```json
{
  "candidates": [
    {
      "id": "EVO-001",
      "title": "SOUL.md layered writing for better responses",
      "type": "prompt-technique",
      "priority": "P0",
      "source_url": "https://reddit.com/r/ClaudeAI/...",
      "source_platform": "Reddit",
      "community_score": 87,
      "summary": "Use hierarchical sections in SOUL.md...",
      "steps": "1. Split SOUL.md into sections\n2. Add priority markers\n3. Test responses",
      "applicable_to": ["All"],
      "use_case": "When agent responses lack structure",
      "initial_score": 8,
      "cumulative_score": 8,
      "trial_count": 0,
      "status": "pending",
      "elimination_reason": null,
      "discovered_date": "2026-03-01",
      "adopted_date": null,
      "notes": ""
    }
  ],
  "metadata": {
    "last_scan": "2026-03-01T09:00:00Z",
    "total_scans": 1,
    "next_evo_id": 2
  }
}
```

## Advantages

- Zero external dependencies
- No API keys needed
- Works offline
- Easy to backup (just copy the file)
- Human-readable

## Limitations

- No built-in UI for browsing candidates (use `cat` or a JSON viewer)
- No multi-agent concurrent access (fine for single-agent setups)
- No automatic backups (add your own with cron + cp)

## Migration

When you outgrow local JSON, export candidates to your preferred platform:

```bash
# Example: convert to CSV for import into Notion/Airtable
cat evolution-candidates.json | python3 -c "
import json, csv, sys
data = json.load(sys.stdin)
if data['candidates']:
    writer = csv.DictWriter(sys.stdout, fieldnames=data['candidates'][0].keys())
    writer.writeheader()
    writer.writerows(data['candidates'])
"
```
