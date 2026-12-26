\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 492\pt }
global = { \key c \minor \omit Staff.TimeSignature }
upper = \absolute { << { bes'4.( d''8 c''4) c''^( | <a' bes'>4) } \\ { a'2( g'4) g'_( | f'4) } >> <f' a' bes'>2 <g' bes'>4 | << { bes'4.( d''8 c''4) c'' } \\ { <f' a'>2( g'4) g' } >> | << { bes'4.( d''8 c''4) g''8([ es'']) } \\ { a'2( g'4) <g' c''>4 } >> |
 <f' as' d''>4 <f' as' d''>2 <f' as' d''>4 | << { d''4.( ~ <d'' f''>8 <c'' es''>4) } \\ { g'2( g'4) } >> <a' bes' d''>4 |
 <g' c'' es''>2 <f' b' d''>4.( <es' c''>8) | <es' g' c''>2 r2 \bar "|."  }
lower = \absolute { <d f>2( <es g>4) <es, es>( | <d, d>) <d, d> <d, d> <d, d> |
 <d, d> <d, d> <es, es> <es g> | <d f>2( <es g>4) <es, es> |
 <b,, b,> <b, b> <b, b> <b, b> | <b, b> <b, b> <c c'> <f, f> |
 <g, g> <g, g> <g,, g,> <g,, g,> | <c, c>2 r2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
