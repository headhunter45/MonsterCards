---
id: cb6c000a-7272-4773-b5e2-af47481b33ad
title: Handle a database that fails to load without crashing
type: bug
status: triage
created_at: 2026-12-29T13:19:50.802593+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - bug
---

# Handle a database that fails to load without crashing

## Overview

**iOS** The app calls `fatalError` when its store cannot be loaded, so it closes at launch with no explanation.

From the code:

> TODO: Handle persistent store load failure gracefully instead of fatalError

- `iOS/MonsterCards/Persistence.swift`, line 68

## Acceptance Criteria

- [ ] The app shows an error instead of crashing
- [ ] The existing database file is left in place
