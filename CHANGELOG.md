# Changelog for v0.6.1

<!--
Release notes for the version named above. They are published as the GitHub release
notes when that version is tagged, and the release is refused while they are empty.
Comments like this one are left out. See the release skill in .agents/skills/release.
-->

There are no changes to how the Android and iOS apps work in this version.

## Builds and releases

- Builds made with the project commands, CI and releases now work out the version from Git
  tags with the same script.
- Tagging a version creates a draft GitHub release with these notes. Publishing it attaches
  the Android APK and AAB, and requires the Android and iOS builds and tests to have passed.
- Pull requests are now built and tested on both platforms.

## For contributors

- `./scripts/env.sh project-help` lists the commands to build, test and lint both apps.
- Work is now tracked in the repository with
  [Open Tasks](https://headhunter45.github.io/OpenTasks/). Run `./oat task list` to see it.
- `AGENTS.md` describes the project's structure and conventions.
