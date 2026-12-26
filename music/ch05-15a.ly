\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 492\pt }
global = { \key c \minor \omit Staff.TimeSignature \partial 2. }
upper = \absolute { <g g'>4 <ces' fes' as'> <d' a' bes'> |
 <es' g' c''>\f << { c''2 c''8([ es'']) } \\ { <c' g'>2 g'4 } >> |
 << { <b' d''>8([ c'']) } \\ { as'4 } >> << { c''2 g''8([ es'']) } \\ { g'2 <g' c''>4 } >> |
 << { c''4 } \\ { g'4 } >> << { c''2 c''8([ es'']) } \\ { <c' g'>2 s4 } >> |
 << { <b' d''>8([ c'']) } \\ { as'4 } >> << { c''2 es''8([ c'']) } \\ { g'2 g'4 } >> |
 <f' a' bes'>4\p <f' a' bes'>2 <g' bes'>4 | << { bes'4.( d''8 c''4) c'' } \\ { <f' as'>2 g'4 g' } >> }
lower = \absolute { <g, g>2 <f,! f!>4 | \repeat unfold 4 { <es, es>4 } | <f, f> \repeat unfold 3 { <es, es>4 } |
 \repeat unfold 4 { <es, es>4 } | <f, f> \repeat unfold 3 { <es, es>4 } |
 \repeat unfold 4 { <d, d>4 } | <d, d> <d, d> <es, es> <es g> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
