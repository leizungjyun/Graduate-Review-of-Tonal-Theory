\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 371\pt }
global = { \key bes \major \time 3/4 \partial 4 }
upper = \absolute { d'8.(\p es'16) | f'2 \acciaccatura a'8 g'16([ f' g' a']) | bes'4( f') \acciaccatura a'8 g'16([ f' g' a']) | bes'8.-![ a'16-! bes'8.-! c''16-! d''8.-! e''16-!] }
lower = \absolute { r4 | bes,8([ bes d' bes es' c'] | d'8[ cis' d' bes es' c'!] | d'[ cis' d' a bes g]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
