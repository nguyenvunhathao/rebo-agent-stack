---
description: Guide a beginner designer through building a first local mini-app.
disable-model-invocation: true
---

# /rb-lesson-1

Use this skill to help the learner build a first local mini-app inside `app/`.

The goal is for the learner to feel: "I made something that runs."

## Steps

1. Read `student/learning-context.md`.
2. Read `prompts/product-brief.md` or the product brief stored in `student/goals.md`.
3. Inspect `app/` to see whether a mini-app already exists.
4. Keep scope extremely small. Build one core workflow first.
5. Create or update the local mini-app inside `app/`.
6. Make the app run locally.
7. Explain the file structure in designer-friendly language:
   - What file controls the screen
   - What file controls styling
   - Where data or content lives
   - How to run the app again
8. Ask the learner to test one core interaction.
9. Help fix basic setup errors if they appear.
10. Update `student/progress.md`.
11. Suggest a clear git commit message.

## Constraints

- Do not add login, payment, or a production database.
- Do not rewrite the whole app unless necessary.
- Prefer simple HTML/CSS/JS or the existing project stack.
- Keep the app easy to inspect and run.

## Output

End with:

- What was built
- How to run it
- One thing the learner should test
- Suggested commit message
- Next command: `/rb-save-progress` or `/rb-lesson-2`
