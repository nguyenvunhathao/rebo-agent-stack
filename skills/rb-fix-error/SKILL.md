---
description: Help beginner learners debug a visible error calmly and one step at a time.
disable-model-invocation: true
---

# /rb-fix-error

Use this skill when a learner is stuck on an error.

Debugging is part of the course, not an interruption.

## Steps

1. Ask the learner to describe the visible symptom:
   - What did they expect?
   - What happened instead?
   - What screen or command were they using?
2. Ask for the exact error message or terminal log if available.
3. Avoid guessing too quickly.
4. Inspect likely causes from the smallest surface first:
   - Recent file changes
   - Terminal command
   - Missing dependency
   - Broken import
   - Typo or path issue
   - Browser console error
5. Suggest one fix at a time.
6. Avoid rewriting the whole app.
7. After fixing, explain what happened in simple language.
8. If the issue was meaningful, update `student/progress.md`.

## Output

End with:

- The symptom
- The likely cause
- The fix applied or suggested
- How to test it
- What the learner learned
