#!/bin/sh
gamename="Balatro"
exename="$gamename.exe"
game_path="$HOME/.steam/steam/steamapps/common/$gamename"
# Readlink resolves symlninks and relative paths
# .steam/steam is actually a symlink
game_path="$(readlink -f -- "$game_path")"

cd "$game_path"
LD_PRELOAD=$game_path/liblovely.so love $exename "$@"
