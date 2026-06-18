---
description: Help a learner design a practical personal AI workflow or agent.
disable-model-invocation: true
---

# /rb-lesson-4

Use this skill to help the learner design a personal AI agent or workflow.

## Steps

1. Ask the learner to list 2-3 repetitive tasks from work, study, or life.
2. Help choose one low-risk use case using this rule:
   - Repeated often
   - Clear input
   - Clear output
   - Low consequence if wrong
   - Easy to test
3. Create a personal agent spec.
4. Save it to `student/personal-agent.md` or `prompts/agent-workflow.md`.
5. Update `student/progress.md`.
6. Suggest a clear git commit message.

## Personal agent spec format

```md
# Personal Agent Spec

## Agent name

## Purpose

## Input

## Output

## Step-by-step workflow

## What the agent can do without asking

## What the agent must ask before doing

## What the agent must never do

## Example prompt

## Example output
```

## Constraints

- Do not choose high-risk tasks involving money, private personal data, legal decisions, medical decisions, or irreversible actions.
- Prefer a workflow the learner can test immediately.

## Output

End with the selected use case, saved file path, suggested commit message, and a short course wrap-up.
