---
id: f73f34a8-6d06-4234-a38d-fcd26d9a81ed
title: Combine the similar list item layouts
type: chore
status: triage
created_at: 2026-12-29T13:19:46.300087+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Combine the similar list item layouts

## Overview

**Android** Several list item layouts are nearly the same and could be one shared layout.

From the code:

> TODO: combine all of these similar list layouts into a single one

- `Android/app/src/main/res/layout/monster_list_content.xml`, line 6

## Acceptance Criteria

- [ ] The similar layouts are identified
- [ ] They are replaced with one shared layout and the lists look unchanged
