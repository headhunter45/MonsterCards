---
id: c8643462-a140-42bf-ac29-e121cbc7b045
title: Move the library subscription out of its list adapter
type: chore
status: triage
created_at: 2026-12-29T13:19:44.733696+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - chore
---

# Move the library subscription out of its list adapter

## Overview

**Android** `LibraryRecyclerViewAdapter` subscribes to its own data. Consider having the owner subscribe and call `setItems` on the adapter.

From the code:

> TODO: consider moving this subscription out of the adapter and make the subscriber call setItems on the adapter

- `Android/app/src/main/java/com/majinnaibu/monstercards/ui/library/LibraryRecyclerViewAdapter.java`, line 80

## Acceptance Criteria

- [ ] It is decided whether to move the subscription
- [ ] If moved, the adapter only receives items and the library still updates
