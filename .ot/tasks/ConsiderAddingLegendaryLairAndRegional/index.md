---
id: a30fbda8-9037-4711-ba0d-2fd6a9a00ca9
title: Consider adding legendary, lair and regional properties to monsters
type: feature
status: triage
created_at: 2026-12-29T13:19:46.493722+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Consider adding legendary, lair and regional properties to monsters

## Overview

**iOS** Imported files carry these properties, but the importer does not copy them to the monster.

From the code:

> TODO: Think about adding legendary properties isLegendary, legendariesDescription, isLair, lairDescription, lairDescriptionEnd, isRegional, regionalDescription, regionalDescriptionEnd

- `iOS/MonsterCards/Helpers/MonsterImportHelper.swift`, line 57

## Acceptance Criteria

- [ ] It is decided which of the listed properties to support
- [ ] The chosen properties are imported and saved
