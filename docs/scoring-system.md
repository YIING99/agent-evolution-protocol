# Scoring System

## Overview

AEP uses a two-phase scoring system:

1. **Initial Score** — assigned during Green Zone scanning (discovery)
2. **Cumulative Score** — updated during Yellow Zone trials (verification)

## Initial Scoring (1-10)

Applied when a skill is first discovered during community scanning.

### Positive Signals

| Signal | Points | Rationale |
|--------|--------|-----------|
| Complete code/config examples | +3 | Actionable content is the highest value signal |
| High community engagement | +2 | Reddit >50 upvotes, GitHub >100 stars, HN >30 points |
| Confirmed working by others | +2 | "Tested and works" replies indicate reliability |
| Clear use case described | +1 | Knowing WHEN to use a skill matters |
| Simple steps (3 or fewer) | +1 | Lower implementation barrier = higher adoption |

### Negative Signals

| Signal | Points | Rationale |
|--------|--------|-----------|
| Concept only, no implementation | -2 | Ideas without steps are not actionable |
| Requires paid services / complex deps | -3 | High barrier = low practical value |
| Potential security risk | -5 | Reading .env, external data transmission, elevated permissions |

### Threshold

- **>= 5: Write to candidate database**
- **< 5: Discard silently**

### Scoring Examples

**Score 8 — High quality:**
```
Reddit post: "Here's my SOUL.md trick for better code reviews" (87 upvotes)
- Complete SOUL.md snippet: +3
- Community score 87: +2
- Multiple "works for me" replies: +2
- Clear use case (code review): +1
Total: 8/10 -> Write to DB
```

**Score 3 — Low quality:**
```
Twitter thread: "AI agents will revolutionize everything in 2026"
- No code or config: +0
- Some engagement: +1
- Concept only: -2
- Pure speculation: +0
Total: 3/10 -> Discard (below 5)
```

## Priority Classification

| Priority | Type | What Counts |
|----------|------|------------|
| P0 | Directly usable | Tips for SOUL.md, integration recipes, config optimization |
| P1 | AI dev best practices | Prompt engineering, MCP servers, RAG strategies |
| P2 | Automation solutions | Email organization, price monitoring, report generation |
| P3 | Novel creative approaches | Multi-agent workflows, competitive analysis, content generation |

### What Gets Discarded (Always)

- Pure theory, predictions, speculation ("AI will...")
- No implementation steps
- Marketing content, product promotions
- Paid-only solutions with no free alternatives
- Outdated information for old versions

## Cumulative Scoring (Yellow Zone)

Updated after each trial use in real conversations.

| Outcome | Score Change |
|---------|-------------|
| User explicitly approves / thanks | +2 |
| Task completed better than usual | +1 |
| No noticeable change | +0 |
| User corrects / shows concern | -3 |
| Causes errors or confusion | -5 |

### Lifecycle Thresholds

| Cumulative Score | Status | Action |
|-----------------|--------|--------|
| >= 8 | **Verified** | Generate evolution proposal for human approval |
| 3 to 7 (after 10+ trials) | **Uncertain** | Ask user to decide |
| <= -3 | **Eliminated** | Record reason, archive card |

## Customization

You can adjust the scoring weights for your specific domain:

```markdown
# In your SOUL.md evolution protocol section:

## Custom Scoring Overrides
- Code examples: +5 (instead of +3, I value code highly)
- Community score threshold: Reddit >100 (instead of >50)
- Security risk: -10 (instead of -5, zero tolerance)
```

The scoring system is a guideline, not a rigid formula. Agents should apply judgment within the framework.
