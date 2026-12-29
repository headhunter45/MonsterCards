---
id: 39a53946-3278-4dd7-877f-bfc1a7e21361
title: Add a short name or nickname to monsters
type: feature
status: triage
created_at: 2026-12-29T13:19:46.882951+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Add a short name or nickname to monsters

## Overview

**iOS** The import format has `shortName`, but the monster has nowhere to store it.

From the code:

> TODO: add shortName or nickname

- `iOS/MonsterCards/Helpers/MonsterImportHelper.swift`, line 104

## Acceptance Criteria

- [ ] A monster can store a short name
- [ ] The short name is filled in on import
