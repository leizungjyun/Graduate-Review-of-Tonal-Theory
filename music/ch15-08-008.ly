\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { g'8.([ a'32 g'] fis'8) d' | bes'8([ g' fis' g']) | <d' c''>2_\markup \dynamic "mfp" | bes'8([ g' fis' g']) | es''4.\fp es''8(~ | es''16[ d'' f'' e''!] g''[ f'' es''! d'']) | \grace { c''16[ d'' es''] } d''8(\p[ c'']) \grace { b'!16[ c'' d''] } c''8([ bes'!]) }
lower = \absolute { <d bes>4( <d a>8) r | r8 <bes d'>([ <a c'> <g bes>]) | <fis a>8([ <d fis> <e! g> <fis a>]) | <g bes>8([ <bes d'> <a c'> <g bes>]) | << { c8[ es g a] } \\ { c4. c8 } >> | << { bes4 s8 f! } \\ { d4 r8 d } >> | << { g8[ c'] g[ c'] } \\ { es4 e! } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
