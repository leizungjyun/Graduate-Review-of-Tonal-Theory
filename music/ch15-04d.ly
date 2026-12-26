\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 468\pt }
global = { \key f \major \time 6/4 \omit Staff.TimeSignature }
upper = \absolute { << { \tempo "Tempo I" <c'' f''>4\p( <c'' e''>2 <a' d''>4 <a' c''>2 | <f'\repeatTie bes'>2 <f' bes'>4 <f' a'>2 <d' g'>4) | <e a f'>2( <g e'>4 <e a f'>2 <c' c''>4) } \\ { a'4 g' a'~_\markup \italic "espressivo" <f' a'> e'_( f') | d'4\< f'~ f'8[ e'] f'4 c' bes\! | a4 d' c'8[ bes] a4 d' e'8[ g'] } >> }
lower = \absolute { << { a4 g( a) f e( f) | d4( f e8[ d] f4 c) bes, | a,4( d <c e>8[ bes,] a,4 d) e8([ g]) } \\ { <f, c>4 <c e>2 d4 <a, c>2 | bes,2 bes,4 f,2 g,4 | d,2 g,4 d,2 c,4 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
