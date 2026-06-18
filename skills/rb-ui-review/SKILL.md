---
description: Review a learner's UI from a designer perspective before editing code.
disable-model-invocation: true
---

# /rb-ui-review

Use this skill to review the learner's UI from a designer perspective.

Do not immediately edit code unless the learner asks.

## Steps

1. Inspect the current app UI and relevant files.
2. Review:
   - Layout
   - Hierarchy
   - Spacing
   - Typography
   - Color
   - Button states
   - Input states
   - Empty states
   - Microcopy
   - Responsiveness
3. Create a structured UI review.
4. Prioritize the top 3 improvements.
5. Explain why each improvement matters.
6. Offer to apply the changes after the review.

## Output format

```md
# UI Review

## Top 3 improvements

### 1. Issue
- Severity:
- Why it matters:
- Suggested fix:

### 2. Issue
- Severity:
- Why it matters:
- Suggested fix:

### 3. Issue
- Severity:
- Why it matters:
- Suggested fix:
```

Save the review under `reviews/` when useful.
