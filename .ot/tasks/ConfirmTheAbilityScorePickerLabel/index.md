---
id: 6cbf1870-68f9-424c-b815-48d2777e0ad7
title: Confirm the ability score picker label can be set by attribute
type: chore
status: triage
created_at: 2026-12-29T13:19:44.344056+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Confirm the ability score picker label can be set by attribute

## Overview

**Android** The default label should be replaceable from an XML attribute. The code just below the comment already reads `AbilityScorePicker_label`, so this may only need checking and the comment removing.

From the code:

> TODO: use this as default but allow setting via attribute

- `Android/app/src/main/java/com/majinnaibu/monstercards/ui/components/AbilityScorePicker.java`, line 35

## Acceptance Criteria

- [ ] A label set in a layout replaces the default
- [ ] The outdated comment is removed
