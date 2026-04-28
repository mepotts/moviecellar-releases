#!/bin/bash
#
# This is the exact script the "Open MovieCellar Library" macOS Shortcut runs.
# The Shortcut wraps this single command in a Run Shell Script action.
#
# What it does:
#   1. Wraps everything in a subshell + sets DEST to a timestamped path so
#      multiple runs never collide (Shortcuts.app's sandbox refuses to
#      overwrite files in ~/Downloads/ that it didn't create itself).
#   2. cp from the Apple TV app's sandboxed cache directory into ~/Downloads/.
#      Read-only on the source. Reading a file Apple already wrote — no escape
#      from any sandbox, no trick.
#   3. open -R reveals the new file in Finder, selected and ready to drag.
#
# The trailing # consumes the Shortcuts.app editor's CRLF line ending so it
# doesn't attach a stray \r byte to the last argument. Without it, Finder
# displays the filename with a "?" rendered for the invisible \r character.
#
# Install: see INSTALL.md (one-click iCloud install, no copy/paste needed).

( DEST="$HOME/Downloads/artworkd-$(date +%Y%m%d-%H%M%S).sqlite" ; cp "$HOME/Library/Containers/com.apple.AMPArtworkAgent/Data/Documents/artworkd.sqlite" "$DEST" && open -R "$DEST" ) #
