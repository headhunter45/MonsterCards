---
id: 0544c47f-1ea8-4ebd-98b9-1780c77c4729
title: Work out what special damage and damage contain on import
type: task
status: triage
created_at: 2026-12-29T13:19:47.076757+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
---

# Work out what special damage and damage contain on import

## Overview

**iOS** The importer ignores `specialDamage` and `damage`. Find out what they hold and whether to import them.

From the code:

> TODO: look into what goes in specialdamage and damage

- `iOS/MonsterCards/Helpers/MonsterImportHelper.swift`, line 107

## Acceptance Criteria

- [ ] The contents of both fields are documented
- [ ] It is decided whether to import them
