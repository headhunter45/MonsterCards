---
id: 4971b73a-a637-4775-b603-9bb35af86efd
title: Hide unnecessary dividers in monster details
type: bug
status: triage
created_at: 2026-12-29T13:19:53.970691+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - bug
---

# Hide unnecessary dividers in monster details

## Overview

**iOS** There should be exactly one divider between neighbouring sections that are present. The code comment gives examples.

From the code:

> TODO: Find a way to hide unnecessarry dividiers.

- `iOS/MonsterCards/Views/MonsterDetailView.swift`, line 240

## Acceptance Criteria

- [ ] Missing sections never leave doubled or stray dividers
