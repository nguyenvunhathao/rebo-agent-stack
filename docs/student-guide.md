# Student Guide

Rebo Agent Stack gives you learning commands inside Claude Code. These commands help you build a small app, improve it, save progress, and turn the work into portfolio material.

## Start here

Open your course workspace in Claude Code and run:

```txt
/rb-follow
```

`/rb-follow` checks where you are in the course and tells you which command to use next. If this is your first time, it will likely recommend `/rb-start`.

The course workspace stores your learning context locally. Rebo does not automatically collect your background. Your notes stay in your own repo so Claude can help you across sessions.

## Recommended flow

Before every lesson or work session, run `/rb-follow`.

The usual course path is:

1. `/rb-start`
2. `/rb-pick-project`
3. `/rb-lesson-1`
4. `/rb-save-progress`
5. `/rb-lesson-2`
6. `/rb-save-progress`
7. `/rb-lesson-3`
8. `/rb-save-progress`
9. `/rb-lesson-4`
10. `/rb-prepare-showcase`

## Before each lesson

1. Open your course workspace in Claude Code.
2. Run `/rb-follow`.
3. Read the recommended next command.
4. Add any question to `student/questions.md`.
5. Run the app or landing page again if the previous lesson created one.

## After each lesson

1. Run `/rb-save-progress`.
2. Run `/rb-next-actions` if you want small homework ideas.
3. Commit and push your work to GitHub.

## When something breaks

Run:

```txt
/rb-fix-error
```

Describe what you see first. Copy the error message or terminal log if there is one. Debugging is part of the course.

Contact the mentor if the app still cannot run after one focused `/rb-fix-error` attempt, if Claude suggests a major rewrite, or if your idea now needs login, payment, private data, or a production database.

## When the app looks rough

Run:

```txt
/rb-ui-review
```

Ask for a review before asking Claude to edit. This helps you understand the design problems first.

## Saving your work

Use GitHub as version history. After meaningful progress, commit your changes with a simple message such as:

```txt
feat: add habit tracker first version
```
