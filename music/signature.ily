\paper { indent = 0 ragged-right = ##t }
\score {
 \new PianoStaff <<
  \new Staff { \omit Staff.TimeSignature \signature s4 }
  \new Staff { \clef bass \omit Staff.TimeSignature \signature s4 }
 >>
}
