---
id: 1b260e00-1168-448c-a0c4-3e111924344a
title: Check that an opened file is a supported monster
type: feature
status: triage
created_at: 2026-12-29T13:19:52.007571+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Check that an opened file is a supported monster

## Overview

**iOS** Check for a minimal set of properties before treating a file as a monster.

From the code:

> TODO: check for some minimal set of properties to ensure this is the expected json schema

- `iOS/MonsterCards/Views/ContentView.swift`, line 64

## Acceptance Criteria

- [ ] The required properties are defined
- [ ] JSON that is not a monster is rejected
- [ ] Unit tests cover valid and invalid files
