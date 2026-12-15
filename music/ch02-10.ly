\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 371\pt }
global = { \key d \major \omit Staff.TimeSignature \cadenzaOn }
sopranoPart = \absolute { fis'2 a' a' d'' d'' d'' e'' cis'' d'' }
altoPart = \absolute { d'2 e' fis' fis' g' fis' e' e' fis' }
tenorPart = \absolute { a2 a a b b d' b a a }
bassPart = \absolute { d2 cis cis b, b, a, g, a, d }
\score {
 <<
  \new PianoStaff <<
    \new Staff { \global << \sopranoPart \\ \altoPart >> \bar "|." }
    \new Staff { \clef bass \global << \tenorPart \\ \bassPart >> }
  >>
  \new Staff { \clef bass \global \bassPart }
  \new FiguredBass \figuremode { <5 3>2 <6 3> <6 4> <5 3> <6 3> <6 4> <6 3> <5 3> <5 3> }
 >>
}
