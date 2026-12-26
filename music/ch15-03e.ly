\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 466\pt }
global = { \key f \major \time 6/4 \omit Staff.TimeSignature }
upper = \absolute { << { <f' bes'>2( <f' bes'>4 <d' bes'>2 <cis' a'>4) | <d' a'>2(_\markup \italic "dim." <g g'>4 <f d' f'>2 e'8[^\markup \italic "rit." d']) } \\ { e'8[\< d'] f'4~ f'8[ e'\!] g'4\> f' e'\! | d'4 a b!8[ cis'] d'4 a <g bes!>8[ \change Staff = "low" e] \change Staff = "high" } >> | d'4^\(_(\> f') <bes f'>_( a') <cis' e' a'>~ <e' a' cis''>8\fermata\)\!\noBeam a'8 \bar "||" \key d \major }
lower = \absolute { << { e8([ d~] <d f>4 e8[ d] g4 f e) | d4( a,) b,!8([ cis] d4 a,) g,8([ e,]) | <a, a>2 <a, a> <a, a>4.\fermata r8 } \\ { bes,2 bes,4 g,2 a,4 | f,2 e,4 d,2 d,4 | d,2 f, s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff = "high" { \global \upper }
 \new Staff = "low" { \clef bass \global \lower }
>> }
