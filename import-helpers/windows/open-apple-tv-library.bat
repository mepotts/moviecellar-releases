@echo off
rem MovieCellar Windows helper.
rem Opens File Explorer with artwork.sqlite selected in your Apple TV library.
rem
rem If Explorer opens to the right folder but there's no artwork.sqlite, Apple TV
rem hasn't synced your library yet. Open the Apple TV app, sign in, wait a moment
rem for your purchases to download, then run this again.

explorer.exe /select,"%USERPROFILE%\Videos\Apple TV\Apple TV Library.tvlibrary\artwork.sqlite"
