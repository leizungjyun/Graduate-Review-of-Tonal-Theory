\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 468\pt }
global = { \key d \major \time 4/4 }
upper = \absolute { \tempo "Allegretto grazioso" a''8([_\markup { \italic "molto" \dynamic p \italic "e dolce sempre" } fis'' e'' fis''] d''[ a' g' a']) | << { b'4.( g'8) a'([ b' a' d'']) | b'4.( g'8) a'([ b' a' fis'']) } \\ { g'8([ e' d' e']) d'4.( fis'8) | g'8([ e' d' e']) d'4.( d''8) } >> }
lower = \absolute { d,4.( a,8 fis4. a,8) | d,4.( a,8 fis4. a,8) | d,4.( a,8 fis4. a8) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
