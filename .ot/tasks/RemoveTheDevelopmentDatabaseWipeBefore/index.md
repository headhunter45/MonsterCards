---
id: ea068dba-be38-4da1-a7e9-7f1ae0677988
title: Remove the development database wipe before production
type: task
status: triage
created_at: 2026-12-29T13:19:50.609166+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
---

# Remove the development database wipe before production

## Overview

**iOS** When a migration fails, the app deletes its database and starts again. This is inside `#if DEBUG`, so release builds are not affected, but debug builds lose their data. Decide whether to keep it.

From the code:

> TODO: Disable wiping database on migration failure before production release.

- `iOS/MonsterCards/Persistence.swift`, line 43

## Acceptance Criteria

- [ ] It is decided whether debug builds may still wipe the database
- [ ] A release build is confirmed never to wipe it
