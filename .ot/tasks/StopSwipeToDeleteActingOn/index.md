---
id: 482f5b60-1965-4e08-80ea-3155376e1d65
title: Stop swipe to delete acting on the languages list header
type: bug
status: triage
created_at: 2026-12-29T13:19:44.539179+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - bug
---

# Stop swipe to delete acting on the languages list header

## Overview

**Android** The languages list has a header row, and swipe to delete should apply only to the languages.

From the code:

> TODO: Make the swipe to delete not happen for the header

- `Android/app/src/main/java/com/majinnaibu/monstercards/ui/editmonster/EditLanguagesFragment.java`, line 29

## Acceptance Criteria

- [ ] The header row cannot be swiped away
- [ ] Languages can still be deleted by swiping
