\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { \change Staff = "down" \stemUp <a c' d'>8[ <a c' d'> <a c' d'> <a c' d'>] \stemNeutral  | \stemUp \change Staff = "down" <bes d'>8^([\pp g \change Staff = "up" <b! f'> \change Staff = "down" g] | \change Staff = "up" <c' es'>8[ \change Staff = "down" g <es c'> fis]) | <d b!>8^([ g <f! d'> g] | <es c'>8[ g <c fis> es]) | \once \override Accidental.extra-offset = #'(-1 . 0) <b,! g>8^([ d <c fis> es] | \once \override Accidental.extra-offset = #'(-1 . 0) <b,! g>8[ d <c fis> es]) | \once \override Accidental.extra-offset = #'(-1 . 0) <b,! g>8^([ d <b, g> d] | \once \override Accidental.extra-offset = #'(-1 . 0) <b,! g>4) r8 \bar "|." }
lower = \absolute { \stemDown c8_([\sf fis,]) fis,-._([ fis,-.]) | g,2 | g,,2 | g,2 | g,,2 | \once \override NoteColumn.force-hshift = #1 <g,, g,>2 | \once \override NoteColumn.force-hshift = #1 <g,, g,>2 | <g,, g,>4 <g,, g,> | <g,, g,>4 s8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
