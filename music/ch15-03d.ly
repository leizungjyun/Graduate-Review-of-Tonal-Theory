\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 480\pt }
global = { \key f \major \time 6/4 \omit Staff.TimeSignature }
upper = \absolute { << { <a a'>4( <d' d''> <c' c''>8[ <bes bes'>]) <a a'>4( <d' d''> <e' e''>8[ <g' g''>]) | <a' c''>4( <f' a'>) <e' a'>( e') <g e'>( <e bes c'>) | <c'' f''>4(_\markup { \dynamic p \italic "dolce" } <c'' e''>2 <a' d''>4 <a' c''>2) } \\ { g'4 f' e'\< g' f' c''\! | c'2\> c' c'\! | a'4 g'8[ a' c'' a'~] <f' a'>4 e'8[ f' a' f'] } >> }
lower = \absolute { << { d8( a,4 d8[ e d]) d8( a,4 f8[ <c, g>\arpeggio e]) | f,8([ c c' a]) a,([ c a e]) c,([ g, e c]) | a4 g8([ a c' a]) f4 e8([ f a f]) } \\ { d,2 g,4 d,2 s4 | s2 a, c, | <f, c>4 <c e>2 d4 <a, c>2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
