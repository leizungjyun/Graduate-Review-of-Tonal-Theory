\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { <c'' a'' c'''>4\f <a' c'' e''>^\markup \italic "ten." <a' c'' f'' a''>\sf <f'' a'' d''' f'''>^\markup \italic "ten." | <e'' g'' c''' e'''>2\f <e'' g'' c''' e'''>4\> <e'' g'' c''' e'''>\! | <f'' b'' f'''>2\p <b' d'' f'' b''> \bar ".|:" \tempo "Allegro con brio" <c'' e'' c'''>4 r r g8.([\p b16] | c'2.) }
lower = \absolute { <a, e a>4\sustainOn <a c' e'>\sustainOff <f, f>\sustainOn <f c' d'>\sustainOff | <g, c e g>\sustainOn r r8 <g g'>8[ <e e'> <c c'>\sustainOff] | <g,, g,>8([ <a,, a,>16 <b,, b,>] <c, c>[ <d, d> <e, e> <fis, fis>]) <g, g>4. g32[^\f f! e d] | << { c'2-^ s2 } \\ { c4 r r2 } >> | <c e g>4\p r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
