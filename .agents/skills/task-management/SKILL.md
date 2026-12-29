---
name: task-management
description: "Manage, query, create, triage and update project tasks with the Open Tasks CLI (./oat, oat.bat on Windows) and .ot/tasks. Use when reading, creating, editing, prioritizing, or updating tasks, acceptance criteria, dependencies, or project progress for any kind of project."
---

# Task Management

Tasks live in `.ot/tasks/<Task>/index.md`, with subtasks in folders inside
their parent's (`.ot/tasks/<Task>/<Subtask>/index.md`). Each file holds YAML
frontmatter (id, title, type, status, size, author, tags) followed by Markdown
sections such as Overview and Acceptance Criteria. Configuration, including the valid statuses and types, is
in [.ot/config.json](../../../.ot/config.json). Read it before creating or
changing tasks; do not assume a project or software stack.

## Environment

The CLI needs Python 3. Run `./oat` on macOS and Linux and `oat.bat` on
Windows; the examples below use `./oat`. The first run downloads the version
pinned in `.ot/config.json` into the ignored `.ot/bin/`. Run `./oat --help`
or `./oat task <command> --help` for every option.

Write commands refuse to run when the repository is in an unsafe version
control state (for example mid-merge). Do not add `--force` unless the user
agrees.

## Valid Values

The CLI does not reject values missing from the config, and `./oat check` does
not flag them, so use only the configured ones:

- Statuses: `planning`, `triage`, `research`, `ready`, `in_progress`,
  `testing`, `blocked`, `paused`, `done`, `cancelled`.
- Types: `task`, `chore`, `feature`, `bug`, `epic`.
- Sizes: `small`, `medium`, `large`.

If `.ot/config.json` lists different values, it wins; update this list.

## Querying

```bash
./oat task list
./oat task list -s ready
./oat task list -s planning,triage,research
./oat task list -t bug --tag campaign
./oat task list --json
./oat task show a1b2c3
./oat task get-dependencies a1b2c3
```

IDs can be shortened to their first six characters. `show` also accepts a
title.

## Creating and Updating

```bash
./oat task create --no-edit -t task -s triage -m "Task title" --overview "Goal, context and requirements."
./oat task create --no-edit -t chore -s ready -m "Subtask title" -p a1b2c3
./oat task status a1b2c3 in_progress
./oat task update a1b2c3 -m "Updated title" --size small --tag campaign
./oat task update a1b2c3 --overview "Revised overview."
./oat task comment a1b2c3 "What changed and how it was checked."
./oat task add-dependency a1b2c3 d4e5f6
```

- Always pass `--no-edit` to `create`; `edit` and `create --edit` open an
  interactive editor.
- `add-dependency CHILD DEPENDENCY` records that CHILD depends on DEPENDENCY.
- Tags group work by area (for example an app or subproject). Reuse existing
  tags; list them with `./oat task list --json`.
- The CLI has no flag for acceptance criteria. Edit the Acceptance Criteria
  checklist in the task's `index.md` directly, replacing the template's
  placeholder items with real criteria and checking items off as they are
  met. Change frontmatter only through the CLI.
- If the project uses a numbering convention in task titles (such as a
  `XX-01` prefix), continue it; Open Tasks IDs themselves are generated.

## Lifecycle and Review

- `planning` / `triage` / `research` scope work; `ready` permits execution;
  `in_progress` tracks active work; `testing` awaits human verification;
  `blocked` waits on a dependency or decision; `cancelled` is no longer
  needed.
- `testing` applies to any project, including writing and research. It need
  not involve automated tests. Humans, not working agents, move work to
  `done`.
- Before moving work to `testing`, add a comment saying what was done and how
  it was checked.
- Run `./oat check` after changing tasks or `.ot/config.json`, and
  `./oat task show <id>` to confirm what was saved.
- If the CLI cannot run, say so. With the user's agreement, edit the task
  files by hand following the template in `.ot/templates/tasks/`; do not claim
  CLI verification that did not happen.
