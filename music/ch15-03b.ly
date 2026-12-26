\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 482\pt }
global = { \key f \major \time 6/4 \omit Staff.TimeSignature }
upper = \absolute { << { <a' c''>4( <f' a'>) <e' a'>( e') <g e'>( <e bes c'>) | <c'' f''>4( <c'' e''>2 <a' d''>4 <a' c''>2 | <f' bes'>2 <f' bes'>4 <f' a'>2 <e' a'>4) | <f' a'>2( <bes e' g'>4 <d' f'>2 e'8[^\markup \italic "rit." d']) } \\ { c'2\> c' c'\! | a'4 g'8[\< a' c''\> a'~]\! <f' a'>4 e'8[\< f' a'\> f'~]\! | f'8[ e'] f'4~ f'8[ e'] f'4 c' cis' | d'4\< a bes8[ c'!] d'4 a\! b! } >> }
lower = \absolute { << { c2 c c(~ | <c a>4) g8([ a c' a]) f4 e8([ f a f]) | e8([ d~] <d f>4 e8[ d] f4 c) cis( | d4 a, bes,8[ c!] d4 a,) gis8[ e] } \\ { f,2 a, c | f,4 <c e>2 d4 <a, c>2 | bes,2 bes,4 f,2 a,4 | d,2 g,4 d,2 <e, gis,>8[ e,] } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
