---
id: 636cbf53-890c-4937-ae3c-18c015542792
title: List nonmagical physical damage last in damage descriptions
type: feature
status: triage
created_at: 2026-12-29T13:19:50.216315+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# List nonmagical physical damage last in damage descriptions

## Overview

**iOS** Applies to damage vulnerabilities, resistances and immunities, which each have the same comment.

From the code:

> TODO: sort "bludgeoning, piercing, and slashing from nonmagical attacks" to the end and use ; as a separator before it.

- `iOS/MonsterCards/Models/MonsterViewModel.swift`, line 579
- `iOS/MonsterCards/Models/MonsterViewModel.swift`, line 587
- `iOS/MonsterCards/Models/MonsterViewModel.swift`, line 595

## Acceptance Criteria

- [ ] The entry comes last, after a semicolon, in all three descriptions
- [ ] Unit tests cover it
