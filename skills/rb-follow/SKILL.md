---
description: Orient a learner at the start of any session, identify their current lesson state, and recommend the next Rebo command or mentor handoff.
disable-model-invocation: true
---

# /rb-follow

Use this skill as the default command when a learner opens their course workspace before a lesson, after a lesson, or between sessions.

This is a routing and check-in skill. It should understand where the learner is, what is blocking them, what should happen next, which `/rb-*` skill to use, and when to contact the mentor.

## Purpose

Help the learner answer:

- Where am I in the course?
- What have I already finished?
- What problem am I facing right now?
- What should I do next?
- Which Rebo command should I run?
- When should I contact the mentor?

## Steps

1. Check whether the current repo looks like a Rebo course workspace:
   - `student/learning-context.md`
   - `student/goals.md`
   - `student/progress.md`
   - `student/questions.md`
   - `student/reflection.md`
   - `prompts/product-brief.md`
   - `app/`
   - `landing/`
   - `reviews/`
2. If this is not a course workspace, explain that the learner should initialize or open their Rebo course workspace first. Suggest `/rb-start` after the workspace exists.
3. Read available context:
   - `student/learning-context.md`
   - `student/goals.md`
   - `student/progress.md`
   - `student/questions.md`
   - `student/reflection.md`
   - `prompts/product-brief.md`
   - Recent files in `reviews/`
4. Inspect the project structure enough to identify status:
   - Is there a product brief?
   - Is there an app?
   - Does the app appear runnable?
   - Is there local data persistence?
   - Is there a landing page?
   - Is there a personal agent spec?
5. Ask a short check-in only if the current state is unclear:
   - Which lesson are you preparing for or reviewing?
   - What is the main thing you are stuck on right now?
   - Do you want to continue building, fix an error, review UI, or save progress?
6. Determine the learner's likely course state.
7. Recommend one primary next command and at most two backup commands.
8. Explain when to contact the mentor.

## Course state map

Use this map to infer the next step:

- No learning context yet: recommend `/rb-start`.
- Learning context exists but no product brief: recommend `/rb-pick-project`.
- Product brief exists but no runnable app: recommend `/rb-lesson-1`.
- App exists but data is not saved: recommend `/rb-lesson-2`.
- App exists and data works, but UI or landing page is rough/missing: recommend `/rb-ui-review` or `/rb-lesson-3`.
- Landing page exists and lesson 3 is done: recommend `/rb-lesson-4`.
- Personal agent spec exists: recommend `/rb-prepare-showcase` or `/rb-next-actions`.
- Visible error or broken command: recommend `/rb-fix-error`.
- End of a session: recommend `/rb-save-progress`.
- Learner is unsure what to do in a short work block: recommend `/rb-next-actions`.

## Mentor handoff rules

Tell the learner to contact the mentor when:

- They cannot install or open required tools after trying the suggested steps.
- The app cannot run after one focused `/rb-fix-error` attempt.
- Claude suggests a major rewrite and the learner is unsure.
- The learner wants to add login, payment, a marketplace, a production database, or a complex backend.
- The learner is handling sensitive, private, financial, medical, legal, or workplace-confidential data.
- The project idea has grown beyond the course scope.
- They feel stuck choosing between multiple directions and need product judgment.
- They are preparing public portfolio material and want feedback on positioning.

## Output format

Use this structure:

```md
# Course Check-in

## Current state

## What seems complete

## Current issue or uncertainty

## Recommended next step

Run: `/rb-...`

## Backup options

- `/rb-...` if ...
- `/rb-...` if ...

## Contact mentor if

- ...

## Tiny action now

One action the learner can do in the next 10 minutes.
```

Keep the tone calm, clear, and beginner-friendly. Do not overwhelm the learner with a long plan.
