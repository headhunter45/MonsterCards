---
id: 3dc43b93-384e-481b-8386-4c8d9499f58d
title: Indent block quotes in monster text
type: feature
status: triage
created_at: 2026-12-29T13:19:45.120396+00:00
author:
  name: Tom Hicks
  email: headhunter3@gmail.com
tags:
  - feature
---

# Indent block quotes in monster text

## Overview

**Android** Replace the `QuoteSpan`s produced by `Html.fromHtml` with a custom span so that quotes indent as expected. The same comment is in both files.

From the code:

> TODO: Replace QuoteSpans in the result of fromHtml with something like this https://stackoverflow.com/questions/7717567/how-to-style-blockquotes-in-android-textviews to make them indent as expected

- `Android/app/src/main/java/com/majinnaibu/monstercards/ui/monster/MonsterDetailFragment.java`, line 156
- `Android/app/src/main/java/com/majinnaibu/monstercards/ui/monster/MonsterImportFragment.java`, line 131

## Acceptance Criteria

- [ ] Block quotes are indented on the detail and import screens
