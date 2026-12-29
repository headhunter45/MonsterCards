---
id: d706072a-12d2-4f72-a88f-afc193f53234
title: Confirm the saving throws description is fully ported
type: chore
status: triage
created_at: 2026-12-29T13:19:50.022023+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Confirm the saving throws description is fully ported

## Overview

**iOS** The comment says to port this from Objective-C, but the property already has a Swift implementation. It may only need checking and the comment removing.

From the code:

> TODO: port from objective-c

- `iOS/MonsterCards/Models/MonsterViewModel.swift`, line 475

## Acceptance Criteria

- [ ] All six saving throws give the right text
- [ ] A unit test covers it
- [ ] The outdated comment is removed
