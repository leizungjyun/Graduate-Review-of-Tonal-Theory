\version "2.24.4"
\include "common.ily"
\paper { paper-width = 270\pt indent = 0 }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \cadenzaOn \accidentalStyle forget
 <dis' a'>1 <d'? aes'> \hideNotes d''1 \unHideNotes <d' a'> \hideNotes d''1 \unHideNotes <d' ais'> <des' a'?>
} }
