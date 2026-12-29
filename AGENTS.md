# Monster Cards

Native Android (Java, Room) and iOS (Swift, SwiftUI, Core Data) apps for storing,
importing and sharing 5e stat blocks. The two apps share formats and behaviour,
not code. The repository is public.

## Commands

```bash
source ./scripts/env.sh      # load the commands into bash or zsh
./scripts/env.sh test-all    # or run one without changing your shell
./scripts/env.sh project-help
```

| Command | Does |
| --- | --- |
| `build-all`, `test-all`, `lint-all` | Both platforms; lint is Android only |
| `build-android`, `test-android [name]`, `install-android` | Android; the filter is a Gradle `--tests` pattern |
| `test-android-device` | Instrumented tests; needs a device or emulator |
| `build-ios`, `test-ios`, `test-ios-ui` | iOS simulator; needs macOS and Xcode |

Android needs JDK 21 (found automatically on macOS) and an SDK path in
`Android/local.properties`. iOS tests use the first iPhone of the newest
installed iOS; set `IOS_SIMULATOR_ID` in `scripts/env.local.sh` to choose another.

The commands are functions in [scripts/project-config.sh](./scripts/project-config.sh).
Add new ones there, with a one-line comment directly above each (that is its
help text), and keep `commands` in [project-config.json](./project-config.json)
in step. `scripts/env.sh` is the same file in every project of the workspace, so
do not put project-specific code in it. Machine settings go in
`scripts/env.local.sh`, which Git ignores. Output is also written to `logs/`.

## Structure

- `Android/app/src/main/java/com/majinnaibu/monstercards/`: `data` (Room DAOs),
  `models`, `importers`, `exporters`, `ui`. Unit tests are in `src/test`.
- `Android/app/schemas/`: Room's exported schemas, one per database version, and
  `schema-notes.md` for the columns.
- `iOS/MonsterCards/`: `Models`, `Views`, `Helpers`, `ImportExport`, and the Core
  Data model. Tests are in `iOS/MonsterCardsTests` and `iOS/MonsterCardsUITests`.
- `schemas/`, `examples/`: the import and export formats, with samples.
- `docs/`: the public GitHub Pages (Jekyll) site, including the privacy and terms
  pages the stores link to. Anything added here is published.
- `rulesets/`: Open5e and SR6 ruleset data.
- `src/main/`: leftover code from an unrelated Minecraft plugin. Ignore it.

## Things to know

- A change to a file format, importer or stat calculation normally has to be made
  on both platforms. Use the `cross-platform-change` skill.
- Changing a Room entity means raising the version in `AppDatabase.java`, adding a
  migration, and committing the new exported schema. Never edit an old one.
- `schemas/*.json` are not identical to the published copies in the sibling
  `schemas` project and still use `majinnaibu.com` `$id`s. Compare before changing either.
- `Project.md` and `Project.json` are read by an external project catalogue.
- `.worktrees/` holds stale worktrees. Do not search or edit them.

## Versions and releases

The version comes from Git tags, never from a file: `./scripts/env.sh
project-version` prints it. `MARKETING_VERSION` in the Xcode project and the default
`versionName` in `Android/app/build.gradle` are only fallbacks for builds started from an
IDE. Update both when starting the next version.

Release notes live in [CHANGELOG.md](./CHANGELOG.md). A pushed `v1.2.3` tag gets a
draft GitHub release from CI; `release.yml`, started by hand with the tag,
publishes it. Use the `release` skill. Never tag, push or start a release unless
the user asks.

## Tasks

Work is tracked with [Open Tasks](https://headhunter45.github.io/OpenTasks/) in
`.ot/tasks/`. Use `./oat` (`oat.bat` on Windows; needs Python 3). The
`task-management` and `execute-tasks` skills describe the workflow.

- Use only the statuses and types in [.ot/config.json](./.ot/config.json); the
  CLI does not reject others. Run `./oat check` after changing tasks.
- `planning`, `triage` and `research` scope work, `ready` allows it to start,
  then `in_progress` -> `testing` -> `done`. Agents stop at `testing`; a human
  confirms `done`.

## Rules

- Commit or push only when asked. Leave unrelated changes in the working tree alone.
- Never commit credentials, `.env` files or `scripts/env.local.sh`.
- Do not add D&D Beyond exports of real characters, or rules text that is not SRD content.
