# Windows — Open Apple TV Library helper

Tiny `.bat` file that copies your Apple TV library files into your
Downloads folder so you can drag them into MovieCellar's upload zone.

## Install

1. Download [`open-apple-tv-library.bat`](open-apple-tv-library.bat).
   (Right-click the file in GitHub → **Save link as…**)
2. Move it somewhere convenient — Desktop, Downloads, wherever.
3. Double-click to run.
4. The script copies two files into your Downloads folder with
   timestamped names:
   - `moviecellar-artwork-<timestamp>.sqlite`
   - `moviecellar-library-<timestamp>.tvdb` (if present)
5. File Explorer opens to your Downloads folder.
6. Drag BOTH files into the upload zone at
   [moviecellar.app/import/new](https://www.moviecellar.app/import/new).

The same `.bat` is also available directly from the MovieCellar website
at [moviecellar.app/open-apple-tv-library.bat](https://www.moviecellar.app/open-apple-tv-library.bat).
This GitHub copy is the source-of-truth; the website copy is the
convenience download.

## What it touches on your machine

- **Reads from:** `%USERPROFILE%\Videos\Apple TV\Apple TV Library.tvlibrary\`
  - `artwork.sqlite` (required)
  - `Library.tvdb` (optional — if present, copied; if absent, skipped
    with a console message)
- **Writes to:** `%USERPROFILE%\Downloads\` with timestamped filenames
- **Opens:** File Explorer at your Downloads folder

That's it. The script doesn't modify the originals — it only copies.
Files don't leave your machine until you manually drag them into the
MovieCellar upload zone.

## Re-running

Each run produces fresh timestamped files, so re-importing later (after
you've added new purchases) just works — no overwrite collisions, no
stale data. Old timestamped copies just sit in your Downloads folder
until you delete them.

## Troubleshooting

**"Apple TV library not found":**
Apple TV hasn't synced your library yet. Open the Apple TV app on
Windows, sign in, wait for your purchases to download, then run the
`.bat` again.

**"Library.tvdb not present":**
Older Apple TV installs don't always have this file. The script
continues with `artwork.sqlite` only, and MovieCellar's importer falls
back to its previous fuzzy-matching behavior. You can still upload
just the `.sqlite` file.

**Windows blocks the `.bat` from running:**
You may see "Windows protected your PC" — click **More info** → **Run
anyway**. Windows flags any downloaded `.bat` regardless of source.
The `.bat`'s contents are visible in this repo so you can read them
before running.

**Apple TV app isn't installed:**
Install it from the Microsoft Store. The library folder doesn't exist
until the app has run at least once and signed in.
