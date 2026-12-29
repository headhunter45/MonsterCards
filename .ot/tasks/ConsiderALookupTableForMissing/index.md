---
id: c5aa4a40-59ff-4bad-95d6-3e2ac95514b0
title: Consider a lookup table for missing skill abilities on import
type: chore
status: triage
created_at: 2026-12-29T13:19:46.687479+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Consider a lookup table for missing skill abilities on import

## Overview

**iOS** A skill with a missing or unknown ability currently falls back to Dexterity. A table from skill name to ability would give better defaults.

From the code:

> TODO: consider using a lookup table to make fixing missing stats easier

- `iOS/MonsterCards/Helpers/MonsterImportHelper.swift`, line 83

## Acceptance Criteria

- [ ] It is decided whether to use a lookup table
- [ ] If so, known skills with no ability get the right one on import
