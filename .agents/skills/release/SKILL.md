---
name: release
description: "Prepare, tag or publish a Monster Cards release, write its release notes, or work out why the version or a release workflow is not what was expected. Use when asked to release, cut a version, tag, bump the version, or update CHANGELOG.md."
---

# Release Monster Cards

Versions come from Git tags through `scripts/compute-version.sh`. Only the fallbacks for IDE
builds are kept in files (see step 4).

| Commit | Version |
| --- | --- |
| Tagged `v1.2.3` | `1.2.3` |
| After `v1.2.3`, untagged | `1.2.4-dev` |
| After `v1.3.0-dev`, untagged | `1.3.0-dev` |

`./scripts/compute-version.sh --explain` says which rule applied.

Tagging, pushing and starting the workflow are public steps. Do each one only when the
user has asked for it, and say what it will do first.

## 1. Prepare on `develop`

1. Choose the version with the user, following semantic versioning.
2. Set the first line of `CHANGELOG.md` to `# Changelog for v1.2.3` and write the notes
   under it: what changed for users, not a list of commits. HTML comments are left out.
   `./scripts/changelog.sh notes` prints what will be published, and fails if it is empty.
3. Run `lint-all`, `build-all` and `test-all` through `./scripts/env.sh`.
4. Commit and push `develop`, and wait for CI to pass.

## 2. Tag

```bash
git tag v1.2.3
git push origin v1.2.3
```

CI builds the tag and creates a **draft** GitHub release with the notes. Tags ending in
`-dev` never get one. Suffixes such as `v1.2.3-rc1` become pre-releases.

## 3. Publish

```bash
gh workflow run release.yml --ref main -f tag=v1.2.3
```

The workflow checks that the tag is on `develop` and that "Build and Test" passed for that
commit, fast-forwards `main` to it, creates `release/v1.2.3`, rebuilds, and publishes
the GitHub release with the signed APK and AAB. It changes no branch until those checks pass. The first time, `release.yml` has
to be on `main` before GitHub can start it.

It needs the `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` and
`ANDROID_KEY_PASSWORD` repository secrets. Uploading to the stores is still a manual step.

## 4. Start the next version

1. Reset `CHANGELOG.md` to the next version's header with no notes.
2. Set the fallbacks to the next version, such as `1.2.4-dev`: every `MARKETING_VERSION` in
   `iOS/MonsterCards.xcodeproj/project.pbxproj` and the default `versionName` in
   `Android/app/build.gradle`.
3. Commit both on `develop`. Later builds become `1.2.4-dev` by themselves; for another
   version, tag the commit, for example `v1.3.0-dev`.

## If it fails

- **"would build as version X":** the commit has another, greater tag.
- **No passing build:** CI has not finished or failed for that commit. Fix it there; do
  not work around the check.
- **Fast-forward refused:** `main` has commits that `develop` lacks. Merge `main` into
  `develop`, then make a new tag.
- Never move or delete a published tag. Release the next patch version instead.
