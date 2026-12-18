\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \key g \minor \time 6/8 \partial 8 }
upper = \absolute { << { d''8(~ | d''[ c'' bes'])~ bes'([ bes' a']~ | a'[ a' g']) fis'([ g' bes']) } \\ { s8 | g'4. fis' | d'4 s8 s4. } >> | d''8([ cis'' d'']) r f''!([ es'']) | r gis'([ a'] bes'[ b' c'']) }
lower = \absolute { r8 | <g bes>4. <d c'> | <g bes>4 r8 r4 r8 | <bes g'>4. <c' g'> | <d' fis'>4 r8 r4 r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
