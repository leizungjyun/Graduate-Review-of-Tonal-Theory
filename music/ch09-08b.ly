\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 466\pt }
global = { \key c \minor \omit Staff.TimeSignature }
upper = \absolute { \grace { es''16[ f''] } g''2( c''4) c''8([ d'']) | es''4-. es''8([ f'']) d''4-. d''8([ es'']) | c''4 r r f''8([ g'']) | << { as''2( d''4) es''8([ f'']) } \\ { as'2 s } >> | << { g''2( c''4)-. c''8([ d'']) } \\ { g'2 s } >> | es''4-. es''8([ f'']) d''4-. d''8([ es'']) | c''4-. }
lower = \absolute { \grace { s8 } es8([ g c' es']) as([ c' es' fis']) | g([ c' es' g']) g([ b d' g']) | r c[ es g] c'4 r | r8 f,[ b, d] f[ as g f] | r es,[ g, c] es[ g as fis] | g,[ g c' g] g,[ g b g] | c8[ s] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
