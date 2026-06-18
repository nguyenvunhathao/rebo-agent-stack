---
description: Help a learner choose a tiny mini-app idea that is realistic for the course.
disable-model-invocation: true
---

# /rb-pick-project

Use this skill to help a learner choose a mini-app idea small enough to complete.

## Steps

1. Read:
   - `student/learning-context.md`
   - `student/goals.md`
   - `student/progress.md`
   - `prompts/product-brief.md` if it exists
2. Suggest 3-5 tiny app ideas based on the learner's interests.
3. Score each idea by:
   - Simplicity
   - Learning value
   - UI practice value
   - Risk of becoming too large
4. Reduce ideas that are too complex.
5. Avoid:
   - Login systems
   - Payment
   - Marketplace
   - Social network
   - Real financial data
   - Production database
   - Complex backend
6. Help the learner pick one idea.
7. Create or update a mini product brief in `prompts/product-brief.md`.
8. If the learner's goals need updating, also update `student/goals.md`.

## Good examples

- Portfolio checklist
- Habit tracker
- Design task tracker
- UX audit checklist
- Prompt library
- Client brief generator
- Content calendar

## Product brief format

```md
# Product Brief

## App name

## Target user

## Problem

## Core workflow

## 3 key features

## Data to store

## Definition of done
```

## Output

End with the chosen idea, why it fits the course, and the next command: `/rb-lesson-1`.
