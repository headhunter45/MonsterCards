---
id: d7f3cd6e-3b1d-42c5-8b04-c792f4e2e91f
title: Show an error when a file cannot be opened
type: feature
status: triage
created_at: 2026-12-29T13:19:52.398070+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Show an error when a file cannot be opened

## Overview

**iOS** Errors are only printed, so the user sees nothing when an import fails.

From the code:

> TODO: show an error message to the user that we were unable to open the file and maybe why.

- `iOS/MonsterCards/Views/ContentView.swift`, line 69

## Acceptance Criteria

- [ ] The user is told the file could not be opened, and why if known
