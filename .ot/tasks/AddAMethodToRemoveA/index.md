---
id: 44837d95-3504-495b-aa21-86042c331f10
title: Add a method to remove a monster from a collection
type: feature
status: triage
created_at: 2026-12-29T13:19:48.072550+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Add a method to remove a monster from a collection

## Overview

**iOS** Removing a monster from a collection should not delete the monster itself.

From the code:

> TODO: Add helper method to remove a monster from this collection

- `iOS/MonsterCards/Models/Collection+CoreDataClass.swift`, line 13

## Acceptance Criteria

- [ ] The monster leaves the collection but stays in the library
- [ ] A unit test covers it
