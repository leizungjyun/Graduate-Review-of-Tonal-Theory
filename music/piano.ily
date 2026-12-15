\paper { indent = 0 }
\score {
 \new PianoStaff <<
  \new Staff = "up" { \global \upper }
  \new Staff = "down" { \clef bass \global \lower }
 >>
}
