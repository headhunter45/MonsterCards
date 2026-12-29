---
id: 36a06bec-3447-4c6c-8147-f532381f5314
title: Delete collections
type: feature
status: triage
created_at: 2026-12-29T13:19:51.813039+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Delete collections

## Overview

**iOS** `deleteCollections` is empty, so deleting has no effect.

From the code:

> TODO: Implement collection deletion logic with context saving

- `iOS/MonsterCards/Views/Collections.swift`, line 68

## Acceptance Criteria

- [ ] A deleted collection is removed and stays removed after a restart
- [ ] Its monsters stay in the library
