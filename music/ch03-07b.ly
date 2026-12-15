\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 459\pt }
global = { \time 4/4 }
upper = \absolute { c''4. b'8 d''8.[ c''16] f''8.[ e''16] |
 d''4. cis''8 e''8.[ d''16] g''8.[ f''16] | e''4. dis''8 f''8.[ e''16] a''8.[ g''16] |
 f''16[ g'' a'' g''] f''8[ f''] e''16[ f'' g'' f''] e''8[ e''] |
 d''4. e''16[ f''] g'4. a'16[ b'] | c''4 r4 r2 \bar "|." }
\score { \new Staff { \global \upper } }
