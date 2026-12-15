\version "2.24.4"
\include "common.ily"
\paper { paper-width = 160\pt indent = 0 }
\score { \new Staff \absolute { \omit Staff.TimeSignature \cadenzaOn e'1 e'' e''' } }
