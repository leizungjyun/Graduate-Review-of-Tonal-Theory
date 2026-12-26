\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 466\pt }
global = { \key as \major \time 3/4 \partial 4 }
upper = \absolute { es'4\pp |
 << { as'4 as'4.^( bes'8) | \parenthesize as'4 g'4.^( bes'8) |
 \parenthesize bes'4^( as' bes') | c''2 s4 | c''4 c''4. des''8 } \\ { <c' es'>4 <c' es'>2 | <des' es'>4 <des' es'>2 | r4 es' <des' es'> | <c' es'>2 es'4 |
 <c' es'>4 <c' es'>4.( <des' es'>8) } >> |
 \parenthesize <c' es' c''>4 <bes es' bes'>4.( \parenthesize <c' es' c''>8) |
 \parenthesize <bes es' bes'>4\< <as es' as'>\! << { es''8.[\> des''16]\! | <as' c''>2 } \\ { <es' bes'>4 | es'2 } >> }
lower = \absolute { es4 | << { es4 es2 | es4 es2 | es4 es es | es2 es4 | es es2 | es4 es2 | es4 es es | es2 } \\ { as,2.( | bes,2.) | c2( g,4) | as,2 s4 | as,2.( | des2.) | c2( g,4) | as,2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
