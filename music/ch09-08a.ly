\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 449\pt }
global = { \key c \minor \partial 4. }
upper = \absolute { \tempo "Allegro" g'8-.[\p c''-. d''-.] | es''4.( g''8 d''4. es''8) | c''2 \acciaccatura d''8 c''8([ b' c'' d''] | \acciaccatura f''8 es''[ d'' es'' f'']) g''4-. g''-. | g''2. f''8[ g''] | \grace { f''16[ g''] } as''2( d''4) es''8([ f'']) }
lower = \absolute { r8 r4 | c8([ es g c']) c([ f g b]) | c([ es g c']) es'[ g' es' d'] | c'[ g' <c' es'> g'] <b d'>[ g' <as c'> g'] | g([ b d' g']) g([ b d' g']) | f([ as b d']) f([ as b d']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
