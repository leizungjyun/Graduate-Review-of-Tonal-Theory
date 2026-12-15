\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 370\pt }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \key d \major
 \accidentalStyle forget
 <d' fis' a' cis''>1 \bar "" <e' g' b' d''>1 \bar "" <fis' a' cis'' e''>1 \bar "" <g' b' d'' fis''>1 \bar "" <a' cis'' e'' g''>1 \bar "" <b' d'' fis'' a''>1 \bar "" <cis'' e'' g'' b''>1 \bar "" <d'' fis'' a'' cis'''>1 \bar "||"
} }
