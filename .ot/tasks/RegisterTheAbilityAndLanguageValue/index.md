---
id: 86c688cd-b311-45fc-a395-4990e012566a
title: Register the ability and language value transformers as secure
type: task
status: triage
created_at: 2026-12-29T13:19:47.481162+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
---

# Register the ability and language value transformers as secure

## Overview

**iOS** Work out how to add these transformers to the known set so they work with `NSSecureUnarchiveFromDataTransformerName`. The same comment is in both files.

From the code:

> TODO: figure out how to add this to the set of known transformers so it will work with transformer set to NSSecureUnarchiveFromDataTransformerName

- `iOS/MonsterCards/Models/AbilityViewModel.swift`, line 82
- `iOS/MonsterCards/Models/LanguageViewModel.swift`, line 45

## Acceptance Criteria

- [ ] Both transformers work with secure unarchiving
- [ ] Existing saved monsters still load
