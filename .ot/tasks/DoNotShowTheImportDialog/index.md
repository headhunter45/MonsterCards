---
id: 35519b21-c432-4e75-85c9-e93691a28c4c
title: Do not show the import dialog for unsupported files
type: bug
status: triage
created_at: 2026-12-29T13:19:52.202655+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - bug
---

# Do not show the import dialog for unsupported files

## Overview

**iOS** The import dialog should open only when the file matches a supported monster schema.

From the code:

> TODO: throw or set an err here and don't set isShowingImportDialog to true if the file didn't match any of our supported monster schemas.

- `iOS/MonsterCards/Views/ContentView.swift`, line 66

## Acceptance Criteria

- [ ] An unsupported file raises an error and does not open the dialog
