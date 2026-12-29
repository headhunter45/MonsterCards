---
id: 7979489b-470b-43b5-8af0-0173eb36d220
title: Add a convenience initializer to CollectionMonster
type: chore
status: triage
created_at: 2026-12-29T13:19:48.464998+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Add a convenience initializer to CollectionMonster

## Overview

**iOS** Creating the join entity should take its context, collection, monster ID and ordinal in one call.

From the code:

> TODO: Add convenience initializer convenience init(context: NSManagedObjectContext, collection: Collection, monsterId: String, ordinal: Int64)

- `iOS/MonsterCards/Models/CollectionMonster+CoreDataClass.swift`, line 11

## Acceptance Criteria

- [ ] The initializer sets every field
- [ ] A unit test covers it
