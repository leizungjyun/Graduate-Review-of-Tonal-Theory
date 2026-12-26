\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 333\pt }
global = { \key c \minor \numericTimeSignature \time 4/4 \partial 4 }
upper = \absolute { << { r8 b' | f''8[ es''] c''[ b'] d''[ c''] g''[ f''] | as'4 g' d'' c'' } \\ { g'4 g' f' es' as' f'2 es' } >> \bar "||"  }
lower = \absolute { << { b8[ d'] | c'4 d' c' c' | b2 g } \\ { g,4 c g, as, f, g,2 c, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
