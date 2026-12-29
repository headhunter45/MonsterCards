---
id: bbe4f6d9-f156-47d8-8706-c2d61123548a
title: Support the remaining ability text placeholders
type: feature
status: triage
created_at: 2026-12-29T13:19:47.275749+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Support the remaining ability text placeholders

## Overview

**iOS** Find the other placeholders used in ability text, such as those in the comment, and replace them with calculated values.

From the code:

> TODO: find the other options and implement them [WIS], [WIS STAT], [WIS DMG], [WIS STAT 1d12]

- `iOS/MonsterCards/Models/AbilityViewModel.swift`, line 51

## Acceptance Criteria

- [ ] The supported placeholders are listed
- [ ] Each one is replaced with the right value and covered by a unit test
