---
id: 4ee9afe1-07a5-4e11-b3fe-dc706a81540f
title: Resolve a collection entry to its monster
type: feature
status: triage
created_at: 2026-12-29T13:19:48.664088+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Resolve a collection entry to its monster

## Overview

**iOS** Add a property or fetch method that finds the `Monster` for a `monsterId`.

From the code:

> TODO: Add helper property or fetch method to resolve monsterId to a Monster entity

- `iOS/MonsterCards/Models/CollectionMonster+CoreDataClass.swift`, line 12

## Acceptance Criteria

- [ ] The matching monster is returned
- [ ] A missing monster is handled without a crash
