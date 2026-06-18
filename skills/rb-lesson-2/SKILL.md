---
description: Add simple local data persistence and teach how app data works.
disable-model-invocation: true
---

# /rb-lesson-2

Use this skill to add local persistence to the mini-app and teach the learner how app data works.

## Steps

1. Review the mini-app from lesson 1.
2. Identify what data needs to be saved.
3. Choose the simplest storage approach:
   - `localStorage` for browser persistence
   - `data.json` for structured local data
   - `.md` for journal, reflection, notes, or prompt history
4. Avoid production databases.
5. Explain the difference between:
   - State: what the app remembers while it is open
   - Local storage: what the browser remembers on the same device
   - Local file: data saved in project files
   - GitHub version history: checkpoints of project changes
   - Real database: shared production data, not needed for this course by default
6. Implement local persistence.
7. Test that data persists or can be reloaded.
8. Update `student/progress.md`.
9. Suggest a clear git commit message.

## Important framing

GitHub is version history. Do not describe GitHub as a real-time database.

## Output

End with:

- What data is now saved
- Where it is saved
- How the learner can test persistence
- Suggested commit message
- Next command: `/rb-save-progress` or `/rb-lesson-3`
