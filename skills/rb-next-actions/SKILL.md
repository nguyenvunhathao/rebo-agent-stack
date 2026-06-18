---
description: Suggest three small next actions that a learner can finish in 30-60 minutes.
disable-model-invocation: true
---

# /rb-next-actions

Use this skill after a lesson, review, or stuck moment.

## Steps

1. Read current progress from `student/progress.md`.
2. Inspect the app and landing page only enough to understand the current state.
3. Suggest 3 small actions that can each be done in 30-60 minutes.
4. Keep actions concrete and low-pressure.
5. Avoid overwhelming the learner.
6. If the learner accepts the actions, update `student/progress.md`.

## Examples

- Run the app again locally.
- Fix one UI state.
- Rewrite the hero copy.
- Add one empty state.
- Commit the current progress.
- Write five reflection bullets.

## Output

End with exactly 3 next actions and a suggested first action.
