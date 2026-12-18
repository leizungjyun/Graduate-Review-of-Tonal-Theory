\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 555\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { <d' c''>2 | bes'8([ g' fis' g']) | <g' es''>2\sf | d''8( fis''[ g'']) d''( | c''8) gis''([ a'']) c''( | bes'8[ g''! a' es'']) | g'8.([ a'32 g'] fis'8) r | r16 d''([ bes'' d''] <c'' es''>[ d'' <bes' g''> d'']) }
lower = \absolute { <fis a>8([ <d fis> <e! g> <fis a>]) | <g bes>8([ <bes d'> <a c'> <g bes>]) | c8[ es g c'] | bes4 r8 <bes d'> | <fis d'>4 r8 <fis d'> | <g d'>4 <c c'> | <d bes>4( <d a>8) \clef treble d' | bes'8([ g' fis' g']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
