# Zuse 408 compatibility

## Changes

`grove/sys.kelvin` now declares `[%zuse 408]`.

The [official 408 release notes](https://github.com/urbit/urbit/releases/tag/408k-rc1)
describe Ford's eager compilation of every mark. Changing the Kelvin declaration
alone exposed several previously unused, broken marks in this desk. The update:

- Widens the nonempty legacy contacts group set before calling `run:in`, so its
  recursive empty branches type-check under the new compiler.
- Corrects the noun import molds in the Reel metadata, describe, and undescribe
  marks and the Vitals result and QoS marks.
- Removes three unused Kiln marks (`approve-merge`, `jump`, `sync-update`) whose
  required types are absent from Grove's deliberately reduced `sur/hood.hoon`.
  Grove does not reference these marks; the ship's base desk owns Kiln.
- Uses lowercase, hyphenated UI asset names with hexadecimal content hashes.
  Clay omitted the previous names containing extra dots and mixed-case hashes,
  leaving the HTML without its JavaScript, CSS, and PDF worker. The UI and
  service-worker precache are rebuilt with importable, cache-busting filenames.

The Grove agents and version-8 persisted state format are unchanged. File bytes
continue to live in agent state. This change does not migrate storage or alter
the desktop UI.

## Verified on 2026-09-10

Tests ran on a new, isolated fake `~zod` using the official **Vere 4.6** macOS
ARM64 binary and **408k-rc1** bootstrap pill. Dojo reported `zuse` as `%408`.
This is verification against the 408 release candidate, not a claim that the
later 408 patch releases were individually tested.

- Installing the complete desk succeeded, exercising the eager mark build.
- `+vats %grove` reported `running`, `[%zuse 408]`, and both agents in `desk.bill`;
  Gall logged successful boots of `%grove` and `%grove-fileserver`.
- `-test /=grove=/tests/compatibility/zuse-408` returned `ok=%.y` for both tests:
  empty/nonempty legacy contact group round trips; file upload, idempotent retry,
  exact saved-state round trip, metadata readback, description edit, and deletion.
- A live Dojo upload appeared in the file list. Its share link returned HTTP 200
  and the exact five uploaded bytes (`hello`).
- An authenticated JSON upload through Eyre's channel API appeared in the
  authenticated `/~/scry/grove/files.json` response.
- `/apps/grove/` returned HTTP 200 with the rebuilt UI. Both JavaScript bundles,
  the CSS, and the PDF worker returned HTTP 200 and matched the built files byte
  for byte after Clay import.
- The TypeScript check and production/PWA builds passed, as did all **160 UI
  tests in 18 files**.

The isolated ship did not test cross-ship sharing or perform a live production
409-to-408 OTA. The saved-state test invokes Grove's actual `on-save` and
`on-load` lifecycle code with populated file state.

## Install the local source

On a ship already running `%408`, mount the desk with `|mount %grove`. For a new
local desk, first run `|merge %grove our %base`, then mount it.

Copy the **contents of the repository's `grove/` directory** into the ship's
mounted `<pier>/grove/` directory. Remove these obsolete files from the mounted
copy if present, since copying over an existing desk does not remove files:

```text
mar/kiln/approve-merge.hoon
mar/kiln/jump.hoon
mar/kiln/sync-update.hoon
```

Then run `|commit %grove`. For a new local installation, follow with
`|install our %grove`. Verify with `+vats %grove` and the test command above.

Publish from `~palrum-roclur` to distribute this desk to subscribers. A GitHub
commit or local filesystem change alone does not publish an Urbit desk update.
