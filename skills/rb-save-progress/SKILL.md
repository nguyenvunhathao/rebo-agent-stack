---
description: Save learning progress and reflection after a course session.
disable-model-invocation: true
---

# /rb-save-progress

Use this skill after a lesson or meaningful work session.

## Steps

1. Ask what the learner completed today.
2. Ask what was confusing.
3. Ask what error or challenge happened.
4. Ask what the learner wants to improve next.
5. Update:
   - `student/progress.md`
   - `student/reflection.md`
6. Suggest a clear git commit message.
7. Remind the learner to commit and push.

## Progress entry format

```md
## YYYY-MM-DD - Session note

### Completed

### Confusing

### Challenge or error

### Next improvement

### Suggested commit
```

## Output

End with the saved summary, suggested commit message, and one small next action.
