---
id: 6b40f6c3-7be4-4591-94b1-955e95f9ff28
title: Choose Int or Int64 for monster number fields
type: chore
status: triage
created_at: 2026-12-29T13:19:49.828860+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Choose Int or Int64 for monster number fields

## Overview

**iOS** `MonsterViewModel` mixes `Int` and `Int64`. Pick one and use it wherever possible.

From the code:

> TODO: Determine whether to prefer Int or Int64 for these fields and switch as many as possible to the winner.

- `iOS/MonsterCards/Models/MonsterViewModel.swift`, line 13

## Acceptance Criteria

- [ ] One type is chosen
- [ ] The fields are switched and needless conversions removed
