#!/bin/sh
set -eu
mkdir -p build
for source in music/*.ly; do
  out=build/$(basename "$source" .ly)
  lilypond -dwarning-as-error -I music -o "$out" "$source"
done
