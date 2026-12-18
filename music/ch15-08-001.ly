\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \key g \minor \time 2/4 \partial 8 }
upper = \absolute { d'8\p | bes'8([ g' fis' g']) | <d' c''>2 | bes'8([ g' fis' g']) | <g' es''>2_\markup \dynamic "mfp" | d''8( fis''[ g'']) d''( | c''8) gis''([ a'']) c''( | bes'8[ g''! a' es'']) }
lower = \absolute { r8 | r8 <bes d'>([ <a c'> <g bes>]) | <fis a>8([ <d fis> <e! g> <fis a>]) | <g bes>8([ <bes d'> <a c'> <g bes>]) | c8[ es g c'] | bes4 r8 <bes d'> | <fis d'>4 r8 <fis d'> | <g d'>4 <c c'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
