# Candidate Database Schema

This schema defines the 19 fields for the evolution candidate database. Use this to create your storage backend (Feishu Bitable, Notion, Airtable, or JSON).

## Field Definitions

| # | Field Name | Type | Description | Example |
|---|-----------|------|-------------|---------|
| 1 | `id` | Text | Auto-increment ID | `EVO-001` |
| 2 | `title` | Text | One-line skill description | `SOUL.md layered writing for better responses` |
| 3 | `type` | Single Select | Skill category | `prompt-technique` |
| 4 | `priority` | Single Select | Priority level | `P0` |
| 5 | `source_url` | URL/Link | Original source link | `https://reddit.com/r/...` |
| 6 | `source_platform` | Single Select | Where it was found | `Reddit` |
| 7 | `community_score` | Number | Upvotes/stars/points | `87` |
| 8 | `summary` | Text | 50 words or less core content | `Use hierarchical SOUL.md...` |
| 9 | `steps` | Text | Implementation steps | `1. xxx\n2. xxx\n3. xxx` |
| 10 | `applicable_to` | Multi Select | Which agents can use this | `["Agent-1", "All"]` |
| 11 | `use_case` | Text | When to use this skill | `When agent responses lack structure` |
| 12 | `initial_score` | Number | Score at discovery (1-10) | `7` |
| 13 | `cumulative_score` | Number | Updated after trials | `9` |
| 14 | `trial_count` | Number | Number of trial uses | `5` |
| 15 | `status` | Single Select | Current lifecycle status | `trialing` |
| 16 | `elimination_reason` | Text | Why it was eliminated (if applicable) | `Caused confusion in 3/5 trials` |
| 17 | `discovered_date` | Date | When first found | `2026-03-01` |
| 18 | `adopted_date` | Date | When approved by human | `2026-03-15` |
| 19 | `notes` | Text | Additional context | `Works best with Claude models` |

## Select Options

### `type` Options
- `prompt-technique`
- `tool-usage`
- `architecture`
- `workflow`
- `automation`
- `creative`

### `priority` Options
- `P0` — Directly usable by your agents
- `P1` — AI development best practices
- `P2` — Automation solutions
- `P3` — Novel creative approaches

### `source_platform` Options
- `Reddit`
- `GitHub`
- `HackerNews`
- `Twitter`
- `Other`

### `status` Options
- `pending` — Awaiting first trial
- `trialing` — Currently being tested in conversations
- `verified` — Passed trials, proposal generated
- `eliminated` — Failed trials or security concern
- `uncertain` — Inconclusive after 10+ trials
- `adopted` — Approved by human, written to config

## JSON Schema (for local JSON storage)

```json
{
  "candidates": [
    {
      "id": "EVO-001",
      "title": "Example skill title",
      "type": "prompt-technique",
      "priority": "P0",
      "source_url": "https://...",
      "source_platform": "Reddit",
      "community_score": 87,
      "summary": "50 words or less",
      "steps": "1. Do this\n2. Then this\n3. Finally this",
      "applicable_to": ["Agent-1", "All"],
      "use_case": "When to use this",
      "initial_score": 7,
      "cumulative_score": 7,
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
