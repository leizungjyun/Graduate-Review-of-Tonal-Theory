\version "2.24.4"
\include "common.ily"
\paper { paper-width = 270\pt indent = 0 }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \cadenzaOn
 <d' fes'>1 <dis' f'!> <dis'! fis'> <d'! f'!> <d' fis'> <d' fisis'> <des' fis'>
} }
