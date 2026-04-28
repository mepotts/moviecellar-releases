# macOS — Install the "Open MovieCellar Library" Shortcut

The fastest path is the iCloud one-click install. The shell source is in
[`shortcut-source.sh`](shortcut-source.sh) if you want to read what it
does first, or run it manually in Terminal.

## Install via iCloud (recommended)

1. Open this link on your Mac:
   **https://www.icloud.com/shortcuts/4456ff37c85448ebaabf9d9444235dfd**
2. Tap **Add Shortcut**.
3. Open the **Shortcuts** app on your Mac (Spotlight → "Shortcuts").
4. Find **Open MovieCellar Library** in your list. Click the ▶ button to
   run it.
5. Finder opens with a fresh `artworkd-<timestamp>.sqlite` selected in
   your Downloads folder.
6. Drag that file into the upload zone at
   [moviecellar.app/import/new](https://www.moviecellar.app/import/new).

Each run produces a fresh timestamped file, so you can re-import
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
Terminal window. Same result — a timestamped `.sqlite` lands in
`~/Downloads/` and Finder opens with it selected.

## What it touches on your machine

- **Reads:** `~/Library/Containers/com.apple.AMPArtworkAgent/Data/Documents/artworkd.sqlite`
  (the Apple TV app's local cache database)
- **Writes:** `~/Downloads/artworkd-<timestamp>.sqlite`
- **Opens:** Finder, with the new file selected

That's the entire surface area. Nothing leaves your machine until you
manually drag the file into MovieCellar's upload zone.
