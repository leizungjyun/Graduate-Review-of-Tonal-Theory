\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 460\pt }
global = { \key d \minor \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { << { d'8[ f' bes' g' es'' cis''] | <d'' gis''>8[ a''] cis''2 \bar ":|.|:"
<cis'' e''>4 <cis'' e''> <d'' f''> | <a' cis''> cis''2 |
<fis' c''!>4 c''8[ bes'] <c''^~ es''>4 | <c'' es''!>8[ d'' c'' fis'' g'' a''] } \\ { d'4 r g' | a' a'2 | a'4 g' <f' a'> | e' <e' g'>8[ <g' bes'> <f' a'> <e' g'>] |
es'4 <es' g'>8[ <g' bes'>] fis'[ g'] | a'4 r r } >> }
lower = \absolute { << { f4 g g8[ e!] | f[ d] e2 | a,4 bes,8[ a, cis d] | g,[ a,] bes,2~ |
bes,8[ a, g, es a, g,] | fis,[ g,] <es! fis>2 } \\ { a,4 g, bes, | a, a,2 | s2.*3 | s4 a,2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
