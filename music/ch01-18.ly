\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \cadenzaOn \omit Staff.Stem \accidentalStyle forget
 \set Score.proportionalNotationDuration = #(ly:make-moment 1 4)
 << { c''4~ c'' c''~ c'' c''~ c'' c''~ c'' c''~ c'' c''~ c'' c''~ c''
      c''~ c'' c''~ c'' c''~ c'' c''~ c'' c''~ c'' c''~ c'' }
 \\ { c'' c''' b' b'' bes' bes'' a' a'' as' as'' g' g'' ges' ges'' f' f'' e' e'' es' es'' d' d'' des' des'' c' c'' } >>
} }
