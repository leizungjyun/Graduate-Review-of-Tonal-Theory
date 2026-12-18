\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 555\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { fis''16([ d'' cis'' d''] e''![ fis'' g'' a'']) | bes''16([ d'' <bes'' d'''> d''] <a'' c'''>[ d'' <g'' bes''> d'']) | a''16([ f''! e''! f''] g''[ a'' bes'' c''']) | d'''16([ f'' <d''' f'''>\< f''] <c''' es'''!>[ f'' <bes'' d'''> f'']) | <a'' c'''>16([ d'' <g'' bes''> d''] <fis'' a''>[ c'' g'' bes'])\! }
lower = \absolute { \clef treble <d' c''>2\sf | bes'8([ g' fis' g']) | <f'! es''!>2\sf | <bes' d''>8 bes'([ a' bes']) | fis'8([ g']) d'([ es']) \clef bass }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
