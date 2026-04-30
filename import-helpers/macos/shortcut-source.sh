#!/bin/bash
#
# This is the exact script the "Open MovieCellar Library" macOS Shortcut runs.
# The Shortcut wraps this single command in a Run Shell Script action.
#
# v3 (Sprint 042) — grabs BOTH files MovieCellar's importer can use:
#   1. artworkd.sqlite — Apple TV's local artwork cache (sandbox container).
#   2. Library.tvdb     — Apple TV's encrypted library metadata (Movies folder).
#      Optional but strongly encouraged: it pre-resolves the iTunes Store
#      track IDs so the importer skips fuzzy matching entirely.
#
# On macOS the two files live in DIFFERENT locations (unlike Windows where
# both files live inside the same .tvlibrary bundle):
#
#   ~/Library/Containers/com.apple.AMPArtworkAgent/Data/Documents/artworkd.sqlite
#   ~/Movies/TV/TV Library.tvlibrary/Library.tvdb
#
# Both reads are read-only — the Shortcuts.app sandbox can read these
# without TCC prompts. Nothing is modified in place.
#
# Both copies use a shared timestamp suffix so it's obvious at a glance
# which two files belong together. Multiple runs never collide because
# each run gets a fresh timestamp.
#
# The trailing # consumes the Shortcuts.app editor's CRLF line ending so
# it doesn't attach a stray \r byte to the last argument (Sprint 034
# lesson — without it Finder displays the filename with a trailing "?"
# rendered for the invisible \r character).
#
# Install: see INSTALL.md (one-click iCloud install, no copy/paste needed).

( TS=$(date +%Y%m%d-%H%M%S) && cp "$HOME/Library/Containers/com.apple.AMPArtworkAgent/Data/Documents/artworkd.sqlite" "$HOME/Downloads/moviecellar-artwork-$TS.sqlite" && cp "$HOME/Movies/TV/TV Library.tvlibrary/Library.tvdb" "$HOME/Downloads/moviecellar-library-$TS.tvdb" && open "$HOME/Downloads" ) #
