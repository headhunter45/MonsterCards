---
id: 932e5a17-f6af-48a3-aff4-d408a29919c3
title: Match each search word separately
type: feature
status: triage
created_at: 2026-12-29T13:19:54.163911+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Match each search word separately

## Overview

**iOS** Consider splitting the search text into words and matching each one against any field.

From the code:

> TODO: consider splitting search text into words and if each word appears in any of these fields return true e.g, "large demon" would match large in size and demon in type.

- `iOS/MonsterCards/Views/Search.swift`, line 31

## Acceptance Criteria

- [ ] "large demon" finds large demons
- [ ] Unit tests cover it
