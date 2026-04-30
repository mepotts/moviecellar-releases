# MovieCellar Import Helpers

Tiny helpers that get your Apple TV library files off your local
machine and into MovieCellar's import flow. Published here so you can
read what they do before running them.

## What's here

| File | Platform | What it does |
|---|---|---|
| [`macos/shortcut-source.sh`](macos/shortcut-source.sh) | macOS | The exact script the "Open MovieCellar Library" Shortcut runs. Plain text — read it. |
| [`macos/INSTALL.md`](macos/INSTALL.md) | macOS | One-click iCloud Shortcut install + first-run notes. |
| [`windows/open-apple-tv-library.bat`](windows/open-apple-tv-library.bat) | Windows | Copies your Apple TV library files to your Downloads folder so you can drag them into the upload zone. |
| [`windows/INSTALL.md`](windows/INSTALL.md) | Windows | Download + run instructions. |

## v3 update (Sprint 042) — two files, not one

Earlier versions of these helpers grabbed only `artwork.sqlite`. The
current versions grab two files when possible:

- **`artwork.sqlite`** (or `artworkd.sqlite` on macOS) — Apple TV's local
  artwork cache database. Required.
- **`Library.tvdb`** — Apple TV's encrypted library metadata. Optional
  but strongly encouraged: it pre-resolves iTunes Store track IDs so
  the importer skips fuzzy title matching entirely. Faster and more
  accurate.

Both files are read locally, copied with timestamped filenames into
your Downloads folder, and never leave your machine until you manually
drag them into MovieCellar's upload zone.

If `Library.tvdb` isn't present in your library (older Apple TV
installs sometimes don't have it), the helpers still capture
`artwork.sqlite` and the importer falls back to its previous
fuzzy-matching behavior.

## Where Apple TV stores these files

The two platforms are NOT symmetrical. Windows keeps both files in
the same library bundle; macOS splits them across two locations and
even renames the artwork file.

| Platform | Artwork file | Library file | Same folder? |
|---|---|---|---|
| Windows | `artwork.sqlite` (no `d` suffix) inside `%USERPROFILE%\Videos\Apple TV\Apple TV Library.tvlibrary\` | `Library.tvdb` inside the same bundle | Yes |
| macOS | `artworkd.sqlite` (with `d` suffix) inside `~/Library/Containers/com.apple.AMPArtworkAgent/Data/Documents/` | `Library.tvdb` inside `~/Movies/TV/TV Library.tvlibrary/` | No — two separate locations |

Apple brands the macOS app simply as "TV" (no "Apple" prefix) and
keeps the rendered artwork cache inside the app's sandbox container,
while the library metadata sits in the user-visible `~/Movies/TV/`
folder. Sprint 042's macOS Shortcut copies both into `~/Downloads/`
so you don't have to navigate two paths by hand.

If a helper fails on your machine, the table above gives you the exact
manual paths.

## What these do NOT do

These helpers only **extract files from your local machine** so you
can drag-and-drop them into the upload zone at
[moviecellar.app/import/new](https://www.moviecellar.app/import/new).

They don't:

- Upload your library or contact MovieCellar's servers
- Modify your Apple TV library in any way
- Read anything outside the specific Apple TV cache files
- Run in the background or persist between uses

The actual import (parsing the files, matching titles, building your
collection) happens **after you upload** — that logic lives in the main
MovieCellar app, not here.

## Why these are public

They run on your machine and touch local files. You should be able to
read what they do before running them. The helpers are a few lines of
shell + a Windows batch file — no surprises.

## License

MIT. Use, modify, redistribute as you like.

## Issues

Helper-specific bugs (Shortcut won't run, .bat opens the wrong folder,
etc.) — open an issue here.

Anything else (matching accuracy, app behavior, account questions) —
use the in-app feedback link or email feedback@moviecellar.app.
