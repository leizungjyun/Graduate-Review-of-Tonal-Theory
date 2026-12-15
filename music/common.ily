\version "2.24.4"
#(set-global-staff-size 13)
\paper {
  paper-width = 465\pt
  paper-height = 500\pt
  top-margin = 5\pt
  left-margin = 12\pt
  right-margin = 5\pt
  indent = 34\pt
  ragged-last = ##f
  ragged-bottom = ##t
  print-page-number = ##f
  system-system-spacing.basic-distance = #24
}
\header { tagline = ##f }
\layout {
  \context { \Score \override BarNumber.font-size = #0 }
  \context { \Lyrics \override LyricText.font-size = #0 }
}
startSong = { \key f \major \time 3/4 }
