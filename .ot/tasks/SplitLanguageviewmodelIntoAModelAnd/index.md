---
id: 1ff73997-0174-4d9b-8c18-e8beec6074ea
title: Split LanguageViewModel into a model and a view model
type: chore
status: triage
created_at: 2026-12-29T13:19:48.858268+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Split LanguageViewModel into a model and a view model

## Overview

**iOS** The class is used both as stored data and as view state.

From the code:

> TODO: split this into separate Model and ViewModel classes later.

- `iOS/MonsterCards/Models/LanguageViewModel.swift`, line 10

## Acceptance Criteria

- [ ] The model and view model are separate classes
- [ ] Existing saved languages still load
