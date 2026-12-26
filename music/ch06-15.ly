\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 457\pt }
global = { \key bes \major \time 2/2 \partial 8 }
upper = \absolute { \tempo "Allegretto" bes'8 | d'' r es'' r e''4( f''8)[ d''-.] |
 \appoggiatura d''8 c''8[ b'-. c''-. d''-.] f''4( es''!8)[ a'-.] |
 bes'!8-. bes'4( b'8) c''-. c''4( cis''8) |
 d''8[ c''! d'' <c'' es''>] <bes' d''>4( <a' c''>) }
lower = \absolute { r8 | bes8[ f' c' f'] d'[ f' bes f'] |
 a[ f' bes f'] c'[ f' es' f'] |
 d'[ f' d' f'] a[ f' a f'] | bes[ a bes es] f4 r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
