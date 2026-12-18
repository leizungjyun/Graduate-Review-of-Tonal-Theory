\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 525\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <fis' a'>4 r8 a''16[ g'' fis'' e'' d'' c''!] | b'4( d'8) c''4( d'8) | d''4( g'8) e''4( g'8) | <g' b'>4 r8 <a' fis''>4 r8 }
lower = \absolute { d'16[ cis' d' a fis a] d4 r8 | g16[ fis g d fis g] a[ gis a d gis a] | b[ a b g! a b] c'[ b c' a b cis'] | d'[ cis' d' cis' d' cis'] d'[ e' d' c'! b a] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
