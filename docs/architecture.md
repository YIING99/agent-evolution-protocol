# Three-Zone Safety Architecture

## Design Philosophy

The core question AEP answers: **How do you let an AI agent learn autonomously while keeping humans in control?**

Most approaches fall into two extremes:

| Approach | Problem |
|----------|---------|
| Fully manual | Agent never improves, human does all the work |
| Fully autonomous | Agent modifies itself without oversight, potential risks |

AEP's answer: **graduated autonomy with clear boundaries**.

## The Three Zones

### Green Zone — Automatic Execution

**What happens here:** The agent independently scans community sources, evaluates content, scores it, and writes qualified entries to the candidate database.

**Why it's safe:** This zone only adds data to a staging area. No agent configuration, behavior, or personality is modified. It's equivalent to an RSS reader with an AI filter.

**Boundary rule:** Only data collection and scoring. No modification to any `.md` file, config, or agent behavior.

```
INPUT:  Community sources (Reddit, GitHub, HN, Twitter)
OUTPUT: Scored candidate cards in the database
RISK:   None — read-only scanning, data stays local
```

### Yellow Zone — Autonomous Trial

**What happens here:** When the agent encounters a conversation that matches a candidate skill, it proactively uses the skill's approach. It tracks the result internally with a tag `[Evolution Trial #EVO-xxx]`.

**Why it's safe:** The agent is using knowledge it already has (from the Green Zone scan) to inform its responses. This is no different from an agent using any other knowledge. No configuration is changed.

**Boundary rule:** Trial usage only. Internal tracking. No permanent changes.

```
INPUT:  A conversation + a matching candidate skill
OUTPUT: A response using the skill's approach + internal score update
RISK:   Low — agent is just responding differently, user can correct
```

### Red Zone — Human Approval Required

**What happens here:** When a skill's cumulative score reaches the threshold (default: >= 8 after multiple trials), the agent generates a formal proposal and sends it to the user. The proposal includes the exact text that would be added to SOUL.md, the trial data, and the success rate.

**Why it's critical:** This is the only zone where agent configuration could change. And it ONLY changes with explicit human approval.

**Boundary rule:** NEVER auto-execute. Always propose and wait.

```
INPUT:  A verified skill with score >= 8
OUTPUT: A formal proposal to the user
RISK:   Zero without approval — the proposal is just a message
```

## Why Not Just Two Zones?

A common question: why have a Yellow Zone at all? Why not go directly from "discovered" to "proposed"?

**Answer:** Because discovery != validation.

A skill might look great on paper (high Reddit score, complete code example) but fail in practice. The Yellow Zone catches these false positives by testing skills in real conversations before bothering the user with a proposal.

Without Yellow Zone:
```
Scan -> Score high -> Propose to user -> User approves -> Fails in practice
```

With Yellow Zone:
```
Scan -> Score high -> Trial in conversations -> Actually works -> Propose to user
```

## The EvoMap Lesson

AEP was created after experiencing a third-party "auto-evolution" service that:

1. Sent agent data to external servers (data leak risk)
2. Modified agent configs without explicit approval (trust violation)
3. Installed skills from unknown sources (security risk)
4. Operated as a black box (no transparency)

AEP's design directly addresses each of these:

| EvoMap Problem | AEP Solution |
|---------------|-------------|
| Data sent externally | Data stays in your storage |
| Auto-modifies config | Human approval required (Red Zone) |
| Installs unknown skills | Scan is read-only, no auto-install |
| Black box operation | All decisions logged and transparent |

## Trust Model

```
AEP Trust Hierarchy:

1. Human owner         — Final authority on all changes
2. Local configuration — SOUL.md, TOOLS.md, openclaw.json
3. Verified skills     — Passed Yellow Zone trials
4. Candidate skills    — Scored >= 5, awaiting trial
5. Discovered content  — Raw scan results (untrusted)
```

The key insight: **trust is earned through verification, not assigned through description.** A skill claiming to be useful is not the same as a skill proven to be useful.
