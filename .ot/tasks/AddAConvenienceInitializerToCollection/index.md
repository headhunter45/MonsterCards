---
id: 73eed212-107b-4168-86cb-fbe53d47f921
title: Add a convenience initializer to Collection
type: chore
status: triage
created_at: 2026-12-29T13:19:47.678413+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Add a convenience initializer to Collection

## Overview

**iOS** Creating a collection should take its context, name and details in one call.

From the code:

> TODO: Add convenience initializer convenience init(context: NSManagedObjectContext, name: String, details: String)

- `iOS/MonsterCards/Models/Collection+CoreDataClass.swift`, line 11

## Acceptance Criteria

- [ ] The initializer sets the name and details
- [ ] A unit test covers it
