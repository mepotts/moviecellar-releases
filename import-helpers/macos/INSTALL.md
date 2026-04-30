# macOS — Install the "Open MovieCellar Library" Shortcut

The fastest path is the iCloud one-click install. The shell source is in
[`shortcut-source.sh`](shortcut-source.sh) if you want to read what it
does first, or run it manually in Terminal.

## Install via iCloud (recommended)

1. Open this link on your Mac:
   **https://www.icloud.com/shortcuts/4456ff37c85448ebaabf9d9444235dfd**

   *(NOTE: this is the v2 URL; v3 of the Shortcut is published with
   Sprint 042 and will get a new iCloud URL once the maintainer
   re-publishes it. Until then the v2 Shortcut still works on macOS but
   only grabs the artwork file. Read [`shortcut-source.sh`](shortcut-source.sh)
   for the v3 source you can paste into a Run Shell Script action
   manually.)*

2. Tap **Add Shortcut**.
3. Open the **Shortcuts** app on your Mac (Spotlight → "Shortcuts").
4. Find **Open MovieCellar Library** in your list. Click the ▶ button to
   run it.
5. Finder opens with two fresh files in your Downloads folder:
   - `moviecellar-artwork-<timestamp>.sqlite`
   - `moviecellar-library-<timestamp>.tvdb`
6. Drag BOTH files into the upload zone at
   [moviecellar.app/import/new](https://www.moviecellar.app/import/new).

Each run produces fresh timestamped files, so you can re-import
whenever you've added new movies — no overwrite collisions, no stale
data.

## First-run trust prompt

If macOS says the Shortcut is "untrusted":

- **System Settings → Privacy & Security → Shortcuts**
- Toggle **Allow Untrusted Shortcuts** ON.

Only needed once per Mac.

## Manual alternative — run the script directly

If you'd rather skip Shortcuts.app entirely, copy the contents of
[`shortcut-source.sh`](shortcut-source.sh) and paste them into a
Terminal window. Same result — two timestamped files land in
`~/Downloads/` and Finder opens to the folder.

## What it touches on your machine

- **Reads:**
  - `~/Library/Containers/com.apple.AMPArtworkAgent/Data/Documents/artworkd.sqlite`
    (the Apple TV app's local artwork cache)
  - `~/Movies/TV/TV Library.tvlibrary/Library.tvdb`
    (the Apple TV app's library metadata)
- **Writes:**
  - `~/Downloads/moviecellar-artwork-<timestamp>.sqlite`
  - `~/Downloads/moviecellar-library-<timestamp>.tvdb`
- **Opens:** Finder at your Downloads folder

That's the entire surface area. Nothing leaves your machine until you
manually drag the files into MovieCellar's upload zone.

## Why the two source files live in different places on macOS

macOS's TV.app puts the rendered artwork cache inside a sandbox
container at `~/Library/Containers/com.apple.AMPArtworkAgent/...` while
the library metadata lives in the user-visible `~/Movies/TV/...`
folder. Windows keeps both files together inside one bundle; macOS
splits them. The Shortcut hides this asymmetry from you.
