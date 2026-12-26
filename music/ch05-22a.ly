\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 312\pt }
global = { \key as \major \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { \stemUp \once \omit Stem es'4( \bar "|" as'4) \bar "|" \once \omit Stem as'4( g'4)( \once \omit Stem bes'4) \bar "|" \once \omit Stem bes'4( as'4) bes'4 \bar "|" c''4 \once \omit Stem es'4( \bar "|" c''4) \bar "|" \once \omit Stem c''4( bes'4) \bar "|" \once \omit Stem bes'4( as'4) es''4( des''4) \bar "|"  c''4 \bar "||"  }
lower = \absolute { \stemDown \once \omit Stem es4( as,4) bes,4 s s c4 s g,4 as,4 \once \omit Stem es4( as,4) << { \stemUp es4 s s s s s s } \\ { des4 s4 c4 s g, s as, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
