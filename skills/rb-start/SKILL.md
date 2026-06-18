---
description: Onboard a learner into a Rebo Agent Course workspace and prepare the next course step.
disable-model-invocation: true
---

# /rb-start

Use this skill to help a learner begin or resume a Rebo Agent Course workspace.

## Teaching frame

Rebo Agent Stack is a course operating system for learning AI-assisted product building. It helps designers build small local apps, save progress, review UI, create a landing page, and design a personal AI workflow.

The learner's background is not collected by Rebo automatically. It is stored locally in the learner's own repo as learning context so Claude Code can personalize guidance across sessions.

Use the term "learning context", not "profile".

## Steps

1. Check whether the current repo looks like a Rebo course workspace:
   - `student/learning-context.md`
   - `student/goals.md`
   - `student/progress.md`
   - `app/`
   - `landing/`
   - `reviews/`
2. If the workspace does not exist, suggest initializing one from the Rebo template instead of creating project-local skills.
3. Read existing context from:
   - `student/learning-context.md`
   - `student/goals.md`
   - `student/progress.md`
4. If the files are empty, ask a small set of onboarding questions:
   - What is your current background?
   - How comfortable are you with Figma?
   - Have you used GitHub, VS Code, Terminal, Claude Code, or Codex before?
   - What do you want to achieve after this course?
   - What kind of small app would you enjoy building?
   - What part of code or AI tools makes you feel most unsure?
5. Do not ask for sensitive information such as phone number, private email, exact workplace, address, salary, financial information, or private personal data.
6. Help the learner write one simple learning goal.
7. Update `student/learning-context.md`, `student/goals.md`, and `student/progress.md` when useful.
8. Suggest the next command: `/rb-pick-project`.

## Output

End with:

- A short summary of the learner's current context
- One course goal
- The next command to run
