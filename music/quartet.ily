\paper { indent = 0 }
\score {
 \new StaffGroup <<
  \new Staff { \settings \firstViolin }
  \new Staff { \settings \leadIn \secondViolin }
  \new Staff { \clef alto \settings \leadIn \violaPart }
  \new Staff { \clef bass \settings \leadIn \celloPart }
 >>
 \layout { \context { \Staff \override VerticalAxisGroup.staff-staff-spacing.basic-distance = #12 } }
}
