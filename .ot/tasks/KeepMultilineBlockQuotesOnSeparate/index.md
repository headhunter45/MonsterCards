---
id: 8ec67ed7-ac9c-44ce-89f8-3a075e2257d9
title: Keep multiline block quotes on separate lines
type: bug
status: triage
created_at: 2026-12-29T13:19:44.926182+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - bug
---

# Keep multiline block quotes on separate lines

## Overview

**Android** Block quotes that span several lines should stay multiline on the monster detail and import screens. The same comment is in both files.

From the code:

> TODO: Handle multiline block quotes specially so they stay multiline.

- `Android/app/src/main/java/com/majinnaibu/monstercards/ui/monster/MonsterDetailFragment.java`, line 155
- `Android/app/src/main/java/com/majinnaibu/monstercards/ui/monster/MonsterImportFragment.java`, line 130

## Acceptance Criteria

- [ ] Multiline block quotes keep their line breaks on both screens
