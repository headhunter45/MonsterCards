---
id: 1b9509c6-2b00-4c6f-8c8f-0c72612d1b0a
title: Make case-insensitive text matching locale independent
type: bug
status: triage
created_at: 2026-12-29T13:19:44.150187+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - bug
---

# Make case-insensitive text matching locale independent

## Overview

**Android** `containsCaseInsensitive` calls `toLowerCase()` with the device's default locale, so matches can differ between devices (for example the Turkish dotless i).

From the code:

> TODO: find a locale independent way to do this

- `Android/app/src/main/java/com/majinnaibu/monstercards/helpers/StringHelper.java`, line 76

## Acceptance Criteria

- [ ] Matching gives the same result in every device locale
- [ ] A unit test covers a Turkish locale
