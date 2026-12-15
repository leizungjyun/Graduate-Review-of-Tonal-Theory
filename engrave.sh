#!/bin/sh
set -eu
mkdir -p build
for source in music/*.ly; do
  out=build/$(basename "$source" .ly)
  rebuild=0
  for item in "$source" $(sed -n 's/^\\include "\(.*ily\)"/music\/\1/p' "$source"); do
    if [ ! -f "$out.pdf" ] || [ "$item" -nt "$out.pdf" ]; then rebuild=1; fi
  done
  if [ "$rebuild" = 1 ]; then
    lilypond -dwarning-as-error -I "$PWD/music" -o "$out" "$source"
  fi
done
for d in 2 4 8 16 1. 2. 4. 8.; do
  file="build/note-${d%.}"
  if [ "$d" != "${d%.}" ]; then file="$file-dot"; fi
  if [ ! -f "$file.pdf" ] || [ music/duration.ily -nt "$file.pdf" ]; then
    printf '\\version "2.24.4"\n\\include "duration.ily"\n\\markup \\note { %s } #UP\n' "$d" > "$file.ly"
    lilypond -dwarning-as-error -I "$PWD/music" -o "$file" "$file.ly"
  fi
done
