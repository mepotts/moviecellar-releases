# Windows — Open Apple TV Library helper

Tiny `.bat` file that opens File Explorer at your Apple TV library
folder so you can drag `artwork.sqlite` into MovieCellar's upload zone.

## Install

1. Download [`open-apple-tv-library.bat`](open-apple-tv-library.bat).
   (Right-click the file in GitHub → **Save link as…**)
2. Move it somewhere convenient — Desktop, Downloads, wherever.
3. Double-click to run.
4. File Explorer opens with `artwork.sqlite` selected.
5. Drag that file into the upload zone at
   [moviecellar.app/import/new](https://www.moviecellar.app/import/new).

The same `.bat` is also available directly from the MovieCellar website
at [moviecellar.app/open-apple-tv-library.bat](https://www.moviecellar.app/open-apple-tv-library.bat).
This GitHub copy is the source-of-truth; the website copy is the
convenience download.

## What it touches on your machine

- **Opens File Explorer at:** `%USERPROFILE%\Videos\Apple TV\Apple TV Library.tvlibrary\`
- **Pre-selects:** `artwork.sqlite`

That's it. The script is two lines (one comment, one `explorer.exe`
call). It doesn't copy anything; you manually drag the file from
Explorer into the MovieCellar upload zone.

## Troubleshooting

**Explorer opens but `artwork.sqlite` isn't there:**
Apple TV hasn't synced your library yet. Open the Apple TV app on
Windows, sign in, wait for your purchases to download, then run the
`.bat` again.

**Windows blocks the `.bat` from running:**
You may see "Windows protected your PC" — click **More info** → **Run
anyway**. Windows flags any downloaded `.bat` regardless of source.
The `.bat`'s contents are visible in this repo so you can read them
before running.

**Apple TV app isn't installed:**
Install it from the Microsoft Store. The library folder doesn't exist
until the app has run at least once and signed in.
