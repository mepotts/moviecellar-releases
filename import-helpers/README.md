# MovieCellar Import Helpers

Tiny helpers that get your Apple TV library database off your local
machine and into MovieCellar's import flow. Published here so you can
read what they do before running them.

## What's here

| File | Platform | What it does |
|---|---|---|
| [`macos/shortcut-source.sh`](macos/shortcut-source.sh) | macOS | The exact script the "Open MovieCellar Library" Shortcut runs. Plain text — read it. |
| [`macos/INSTALL.md`](macos/INSTALL.md) | macOS | One-click iCloud Shortcut install + first-run notes. |
| [`windows/open-apple-tv-library.bat`](windows/open-apple-tv-library.bat) | Windows | Opens File Explorer at the Apple TV library folder so you can drag `artwork.sqlite` out. |
| [`windows/INSTALL.md`](windows/INSTALL.md) | Windows | Download + run instructions. |

## What these do NOT do

These helpers only **extract the database from your local machine** so
you can drag-and-drop it into the upload zone at
[moviecellar.app/import/new](https://www.moviecellar.app/import/new).

They don't:

- Upload your library or contact MovieCellar's servers
- Modify your Apple TV library in any way
- Read anything outside the specific Apple TV cache file
- Run in the background or persist between uses

The actual import (parsing the file, matching titles, building your
collection) happens **after you upload** — that logic lives in the main
MovieCellar app, not here.

## Why these are public

They run on your machine and touch local files. You should be able to
read what they do before running them. The helpers are five lines of
shell + a Windows batch file — no surprises.

## License

MIT. Use, modify, redistribute as you like.

## Issues

Helper-specific bugs (Shortcut won't run, .bat opens the wrong folder,
etc.) — open an issue here.

Anything else (matching accuracy, app behavior, account questions) —
use the in-app feedback link or email feedback@moviecellar.app.
