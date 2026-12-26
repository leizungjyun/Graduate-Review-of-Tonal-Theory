\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 580\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { f'8([ f'']) r f''-! e''!([ f'' g'' a'']) | bes''16[ c''' d''' c'''] bes''[ as''! g'' f''] e''![ f'' g'' f''] e''[ d'' c'' bes'] | a'!8-![ a'-!] r f' e'!_([ f' g') a'] | bes'8[ bes'(\trill c'' d'']) << { d''8([ c'']) } \\ { bes'8([ a']) } >> r <bes e'!> | <bes g'>2( <a f'>4) \bar ":|." }
lower = \absolute { f8 f'([ e'! f'] g'[ f' e' es'!]) | d'8([ f) des'!( f)] c'([ f) e'!( f)] | f'8-![ f( e! f] g[ f e es!]) | d4 bes, c c | f4 c f, \bar ":|." }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
