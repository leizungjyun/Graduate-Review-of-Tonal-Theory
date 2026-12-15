\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
\score {
 \new Staff \absolute {
  \omit Staff.TimeSignature \cadenzaOn \accidentalStyle forget
  e'1 f' fis'_"F♯" g' gis'_"G♯" a' ais'_"A♯" b'_"B" c'' cis''_"C♯" d'' dis''_"D♯"
  e'' es''_"E♭" d'' des''_"D♭" c'' ces''_"C♭" bes'_"B♭" a' as'_"A♭" g' ges'_"G♭" f' e'
 }
}
