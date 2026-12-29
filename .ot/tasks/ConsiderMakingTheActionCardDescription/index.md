---
id: 7dcecd82-269d-4ba6-9f52-481d0d292a3e
title: Consider making the action card description scrollable
type: task
status: triage
created_at: 2026-12-29T13:19:45.318403+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
---

# Consider making the action card description scrollable

## Overview

**Android** Long action descriptions may not fit the card. Consider wrapping the description in a scroll view.

From the code:

> TODO: maybe wrap this is a scrollview

- `Android/app/src/main/res/layout/card_action.xml`, line 23

## Acceptance Criteria

- [ ] It is decided whether the description should scroll
- [ ] If so, a long description can be read in full
