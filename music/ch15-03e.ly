\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 466\pt }
global = { \key f \major \time 6/4 \omit Staff.TimeSignature }
upper = \absolute { << { <f' bes'>2( <f' bes'>4 <d' bes'>2 <cis' a'>4) | <d' a'>2(_\markup \italic "dim." <g g'>4 <f d' f'>2 <g e'>8[^\markup \italic "rit." d']) } \\ { e'8[\< d'] f'4~ f'8[ e'\!] f'4\> f' e'\! | d'4 a b!8[ cis'] d'4 a bes!8 s } >> | d'4(\> f' <bes f'> a' <cis' e' a'>~ <e' a' cis''>8\fermata)\! a'8 \bar "||" \key d \major }
lower = \absolute { << { e8([ d] <d f>4 e8[ d] g4 f e) | d4( a,) b,!8([ cis] d4 a,) g,8( e) | <a, a>2 <a, a> <a, a>4. r8 } \\ { bes,2 bes,4 g,2 a,4 | f,2 e,4 d,2 d,8[ e,] | d,2 f, s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
