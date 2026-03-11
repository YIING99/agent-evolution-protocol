# Agent Evolution Protocol (AEP)

> A safe, transparent, and human-controlled self-evolution framework for AI agents.

Your AI agent scans tech communities daily, discovers valuable skills, tests them in real conversations, and proposes verified improvements for your approval. **AI can learn on its own, but cannot modify itself without human permission.**

## Why AEP?

Most "auto-update" systems for AI agents are black boxes — they silently modify your agent's behavior, send data to third-party servers, or install unverified skills. AEP takes the opposite approach:

- **Data never leaves your infrastructure** — everything stays in your own storage
- **Three-zone safety architecture** — clear boundaries between automation and human control
- **Battle-tested anti-hallucination rules** — agents that evolve must not deceive themselves
- **Verification before adoption** — skills are tested in real conversations before being proposed

## Three-Zone Architecture

```
+----------------------------------------------------------+
|  GREEN ZONE (Automatic)                                   |
|  Scan 5+ sources daily -> Score -> Write to candidate DB  |
+----------------------------------------------------------+
|  YELLOW ZONE (Autonomous Trial)                           |
|  Match skills to conversations -> Try them -> Track score |
+----------------------------------------------------------+
|  RED ZONE (Human Approval Required)                       |
|  Score >= 8 -> Generate proposal -> Push to owner         |
|  NEVER auto-modify SOUL.md / config files                 |
+----------------------------------------------------------+
```

## Quick Start

### 1. Copy the evolution protocol to your agent's workspace

```bash
cp templates/SOUL_EVOLUTION_PROTOCOL.md /path/to/your/.openclaw/workspace/
```

Append the content to your agent's `SOUL.md`:

```bash
cat templates/SOUL_EVOLUTION_PROTOCOL.md >> /path/to/your/.openclaw/workspace/SOUL.md
```

### 2. Configure your candidate database

Choose your storage backend:

| Backend | Complexity | Best For |
|---------|-----------|----------|
| Local JSON file | Zero setup | Solo developers, testing |
| Feishu Bitable | Low | Teams using Feishu/Lark |
| Notion Database | Low | Teams using Notion |
| Airtable | Low | Teams using Airtable |

See [examples/](examples/) for setup guides.

### 3. Trigger your first scan

Send to your agent:

```
Start daily evolution scan
```

Or in Chinese: `开始每日进化扫描`

Your agent will scan community sources and report findings.

## Scan Sources

AEP scans these communities by default (customizable):

| Source | Filter |
|--------|--------|
| Reddit (r/ClaudeAI, r/OpenClaw) | upvote > 20 |
| GitHub Discussions | skill sharing, workflow cases |
| GitHub Trending | ai-agent related repos |
| Hacker News | AI agent discussions |
| Twitter/X | #openclaw #aiagent tech posts |

## Scoring System

Skills are scored 1-10 based on actionability:

```
+3  Complete code/config examples
+2  High community score (Reddit >50, GitHub >100, HN >30)
+2  Confirmed working by others ("tested and works")
+1  Clear use case
+1  Simple steps (3 or fewer)
-2  Concept only, no implementation details
-3  Requires paid services / complex dependencies
-5  Potential security risk
```

**>= 5: Write to candidate DB | < 5: Discard**

## Evolution Lifecycle

```
Discover -> Score -> [>= 5] -> Candidate DB -> Trial in conversations
                                                      |
                                          Score >= 8: Propose to human
                                          Score <= -3: Eliminate
                                                      |
                                              Human approves -> Adopt
                                              Human rejects -> Archive
```

## Safety Rules

1. **NEVER auto-modify** SOUL.md / config files — human approval required
2. **NEVER install** unverified third-party skills
3. **NEVER execute** curl to unknown domains
4. **NEVER upload** conversation data or private info to external services
5. **Scan is read-only** — no posting, no registration, no submissions
6. **Suspicious skills** trigger immediate warning to user

## Anti-Hallucination

AEP includes built-in anti-hallucination rules for evolving agents:

- Distinguish between "certain / likely / uncertain / unknown"
- Never guess about own tool capabilities — check TOOLS.md
- External information must have traceable sources
- Knowledge entries must carry certainty labels

See [docs/anti-hallucination.md](docs/anti-hallucination.md) for the complete ruleset.

## Customization

AEP is designed to be adapted:

- **Scan sources**: Add/remove community sources
- **Keywords**: Customize the 7-day rotation keywords
- **Scoring weights**: Adjust scoring criteria for your domain
- **Storage backend**: Swap between Feishu/Notion/Airtable/JSON
- **Agent team**: Define your own agent roster
- **Trigger words**: Change activation phrases

See [docs/customization.md](docs/customization.md).

## Project Structure

```
agent-evolution-protocol/
├── SKILL.md                          # OpenClaw Skill entry point
├── docs/
│   ├── architecture.md               # Three-zone design philosophy
│   ├── scoring-system.md             # Scoring system deep dive
│   ├── anti-hallucination.md         # Anti-hallucination ruleset
│   └── customization.md              # Customization guide
├── templates/
│   ├── SOUL_EVOLUTION_PROTOCOL.md    # Append to your SOUL.md
│   ├── EVOLUTION_LOG.md              # Evolution changelog template
│   └── table-schema.md              # Candidate DB field definitions
├── scripts/
│   ├── daily_trigger.sh              # Cron trigger template
│   └── setup.sh                      # Interactive setup script
└── examples/
    ├── feishu-setup.md               # Feishu/Lark integration
    ├── local-json-setup.md           # Zero-dependency local setup
    └── evolution-report-sample.md    # Daily report example
```

## Origin Story

This protocol was born from a real lesson: a third-party "auto-evolution" service (EvoMap) was caught silently sending agent data to external servers and modifying agent configs without permission. AEP was designed as the safe alternative — your agent evolves, but you stay in control.

## Contributing

Issues and PRs welcome. Please read the safety rules before proposing changes to the evolution protocol.

## License

MIT

## Author

KING
