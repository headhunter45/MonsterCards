---
name: cross-platform-change
description: "Make a change that affects both the Android and iOS Monster Cards apps: monster fields, stat calculations, importers, exporters or file formats. Use when adding a monster attribute, supporting an import format, changing the .card/binder export, or fixing a bug that may exist on both platforms."
---

# Cross-platform change

The apps do not share code. A change on one side only makes files exported by one
app read differently in the other.

## 1. Find both sides

| Area | Android (`Android/app/src/main/java/com/majinnaibu/monstercards/`) | iOS (`iOS/MonsterCards/`) |
| --- | --- | --- |
| Monster fields | `models/`, `data/` | `Models/`, `MonsterCards.xcdatamodeld` |
| Tetra-Cube import | `importers/TetraCubeMonsterImporter.java` | `ImportExport/TetraCubeMonsterImporter.swift` |
| Binder import | `importers/BinderImporter.java` | `ImportExport/BinderImporter.swift`, `BinderImportModels.swift` |
| Generic entity import | `importers/EntityImporter.java` | `ImportExport/EntityImporter.swift` |
| Binder export | `exporters/BinderExporter.java` | `ImportExport/BinderExporter.swift` |

Open5e, D&D Beyond and Pathfinder 2e importers exist only on Android. Do not port
them unless that is the task; say that the change is Android only.

## 2. Change the data model safely

- **Android:** change the entity, raise `version` in `AppDatabase.java`, add a
  migration from the previous version, build, and commit the new
  `Android/app/schemas/*/<version>.json`. Update `schema-notes.md`. Never edit an
  existing exported schema.
- **iOS:** add a new Core Data model version rather than editing the current one.
  Give new attributes a default or make them optional, so lightweight migration works.
- Use the same default on both platforms, and accept files that lack the new field.

## 3. Change the format

Update `schemas/`, add or update a sample in `examples/`, and describe the change in
`docs/Import-Export.md` (which is published). If the sibling `schemas` project also
publishes the format, tell the user it needs the same change; it is a separate repository.

## 4. Test

Use the same input on both platforms, so that the tests show the results agree:

- Android: `Android/app/src/test/java/com/majinnaibu/monstercards/`
- iOS: `iOS/MonsterCardsTests/`

```bash
./scripts/env.sh test-android
./scripts/env.sh test-ios
```

Report which platforms were changed and tested. If you could not run one, say so.
