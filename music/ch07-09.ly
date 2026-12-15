\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \key as \major \omit Staff.TimeSignature \set Score.currentBarNumber = #5 }
upper = \absolute { es'4. as'8 c'4 c' | des'8[ es'] f'[ des'] bes4 es' | es'8[ g'] bes'[ des''] c''[ es'] as'[ f'] | es' r g' r as'2 \bar "||"  }
lower = \absolute { << { r8 <es as c'> <es as c'>[ <es as c'>] r <es as c'> <es as c'>[ <es as c'>] |
 r <es bes des'> <es bes des'>[ <es bes des'>] r <es bes des'> <es bes des'>[ <es bes des'>] |
 <g bes des'>2 <es as c'>8 r <bes f'> r | <as c' es'>[ <as c'>] <bes des'>[ <g bes>] <es as c'>2 } \\ { as,4 r as, r | g, r g, r | es,2 as,8 r des r | es r es, r as,2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
