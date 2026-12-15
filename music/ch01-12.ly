\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
setup = { \omit Staff.TimeSignature \cadenzaOn }
\score {
 \new StaffGroup \with { \omit SystemStartBracket } <<
  \new Staff \absolute { \setup \stopStaff \omit Staff.Clef s1*5 \startStaff \undo \omit Staff.Clef \clef "treble" \set Staff.forceClef = ##t f'1 g' a' g' f' \stopStaff s1*5 }
  \new Staff \absolute { \setup a1 b c' d' e' \set Staff.forceClef = ##t \clef "treble" f' gis' a' gis'! f' e' d' c' b a }
  \new Staff \absolute { \setup \stopStaff \omit Staff.Clef s1*5 \startStaff \undo \omit Staff.Clef \clef "treble" \set Staff.forceClef = ##t fis'1 gis' a' g'! f'! \stopStaff s1*5 }
 >>
 \layout { \context { \Staff \override VerticalAxisGroup.staff-staff-spacing.basic-distance = #16 } }
}
