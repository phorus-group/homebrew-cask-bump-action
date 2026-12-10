# homebrew-cask-bump-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that opens a pull request in a Homebrew tap with the new version and SHA-256 of a cask.

---

## Table of contents

- [What this action does](#what-this-action-does)
- [Usage](#usage)
- [Inputs](#inputs)
- [Outputs](#outputs)
- [Building and contributing](#building-and-contributing)

---

## What this action does

- Checks out `tap-repository` with `token`.
- Writes `version` and `sha256` into the `version` and `sha256` lines of `Casks/<cask>.rb`. It
  stops when the cask has not exactly one of each line, when the version has a character outside
  letters, digits and `.,_-`, or when the SHA-256 is not 64 lowercase hex characters.
- Pushes the branch `bump/<cask>-<version>` and opens a pull request titled
  `Update <cask> to <version>`.
- With `auto-merge: true`, turns on auto-merge, which squashes and merges the pull request once the
  required checks of the tap pass.

## Usage

```yaml
- uses: phorus-group/homebrew-cask-bump-action@main
  with:
    tap-repository: phorus-group/homebrew-tap
    cask: tannin
    version: ${{ steps.version.outputs.version }}
    sha256: ${{ steps.dmg.outputs.sha256 }}
    token: ${{ secrets.HOMEBREW_TAP_TOKEN }}
```

## Inputs

| Input | Default | What it sets |
|---|---|---|
| `tap-repository` | | The tap repository |
| `cask` | | Name of the cask file |
| `version` | | New version |
| `sha256` | | SHA-256 of the new download |
| `token` | | Token that can push and open pull requests in the tap |
| `auto-merge` | `true` | Turn on auto-merge |

## Outputs

| Output | What it is |
|---|---|
| `pull-request-url` | URL of the pull request |

## Building and contributing

`tests/run.sh` runs the bump script on the fixture cask in `tests/fixture`.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
