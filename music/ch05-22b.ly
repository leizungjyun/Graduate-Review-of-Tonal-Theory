\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 215\pt }
global = { \key as \major \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { \stemUp \once \omit Stem es'4( \bar "|" c''4) \bar "|" \once \omit Stem c''4( bes'4) \bar "|" \once \omit Stem bes'4( as'4) des''4 \bar "|"  c''4 \bar "||"  }
lower = \absolute { \stemDown \once \omit Stem es4 as,4 des4 s4 c4 s4 g,4 as,4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
