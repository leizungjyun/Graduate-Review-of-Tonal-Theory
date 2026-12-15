\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 457\pt }
global = { \omit Staff.TimeSignature \time 3/4 }
upper = \absolute { \tuplet 3/2 4 { e'8[ a' c''] e''[ a'' c'''] e'''-![\sf c''' a'']  | e'''-![\sf b'' gis''] e''[ b' gis'] e'[ gis' b']  | e'8[ a' c''] e''[ a'' c'''] e'''-![\sf c''' a'']  | e'''-![\sf b'' gis''] e''[ b' gis'] e'[ gis' b']  } }
lower = \absolute { <a, a>2. | <b, b> | <c c'> | <d d'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
