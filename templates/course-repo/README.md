# Rebo Agent Course Workspace

This is a student learning workspace for Rebo Academy's AI Agent / Vibe Code course.

Run Rebo commands in Claude Code from this repo:

```txt
/rb-follow
/rb-start
/rb-pick-project
/rb-lesson-1
/rb-lesson-2
/rb-lesson-3
/rb-lesson-4
/rb-save-progress
```

## Structure

- `student/` contains learning context, goals, progress, questions, and reflections.
- `app/` contains the local mini-app.
- `app/data/` contains local JSON or Markdown data.
- `landing/` contains the showcase landing page.
- `prompts/` contains reusable prompt templates.
- `reviews/` contains lesson reviews and mentor notes.

## Course habit

Before each lesson or work session:

1. Run `/rb-follow`
2. Follow the recommended next command
3. Write questions in `student/questions.md`

After every meaningful session:

1. Save progress with `/rb-save-progress`
2. Commit changes to GitHub
3. Write down the next small action
