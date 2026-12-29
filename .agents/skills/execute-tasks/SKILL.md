---
name: execute-tasks
description: "Execute and complete a specified list of project tasks sequentially. Use when asked to work on, implement, execute, or do a set of task IDs. Supports writing, research, planning, software, and other projects; verifies results, records human review steps, and transitions completed work to testing with the Open Tasks CLI."
---

# Execute Tasks

## Orient

1. Read [AGENTS.md](../../../AGENTS.md) and
   [project-config.json](../../../project-config.json).
2. Load the `task-management` skill and read each requested task with
   `./oat task show <id>` (`oat.bat` on Windows). Short IDs and titles work.
   Do not assume a software project.
3. Confirm each task is `ready`, or already `in_progress` for you. Check
   `./oat task get-dependencies <id>` for unfinished dependencies. If a task
   is not ready, explain its status and ask for direction; do not silently
   bypass blocked or unscoped work.
4. Inspect existing materials and changes. Preserve unrelated work.

## Execute Sequentially

For each task:

1. Move it to `in_progress` with `./oat task status <id> in_progress`.
2. Resolve material ambiguities with the user and agree on acceptance
   criteria. Write them into the task's Acceptance Criteria checklist in
   `.ot/tasks/<Task>/index.md` if they are missing or still the template's
   placeholders.
3. Complete the requested deliverable using the project's established methods.
   For a novel this may be manuscript edits; for research it may be source
   analysis; for software it may be code. Do not invent a language or platform.
4. Update directly related documentation and verify the acceptance criteria.
   Check `project-config.json` for configured verification commands (e.g.
   `test`, `lint`, or `build`) and run them when applicable. For non-command
   workflows, review deliverables and report what still needs human judgment.
5. Check off the criteria that were met in the task file.
6. Record step-by-step human verification in `docs/task-verification.md`,
   under a heading with the task's short ID and title, creating the file if
   needed. Include expected results and limitations.
7. Add a comment with `./oat task comment <id> "..."` saying what was done and
   how it was checked.
8. Move successful work to `testing` with `./oat task status <id> testing`,
   run `./oat check`, and confirm with `./oat task show <id>`. Never mark your
   own work `done`.
9. Record newly discovered work as new tasks
   (`./oat task create --no-edit ...`); do not expand scope silently.

Stop and explain blockers when an acceptance criterion cannot be met. Do not
present unverified work as complete.

## Persistence

- Do not commit unless asked. If asked, inspect `git status` and include the
  task and verification changes relevant to the deliverable. Do not stage
  unrelated edits blindly.
- Use descriptive commit messages naming the task and the required co-author
  trailer where applicable.
- If project-description documents exist, check their last update and refresh
  verification timestamps after major changes or 20 commits. Do not require
  nonexistent project-specific documents.
- Human reviewers move `testing` to `done` and migrate verification steps to
  `docs/human-tests.md`, creating it when first needed.
- If the CLI cannot run, disclose that and agree on a manual workflow with
  the user rather than reporting fabricated checks.
