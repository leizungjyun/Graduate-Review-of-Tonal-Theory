\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 305\pt }
global = { \key b \major \time 4/4 }
upper = \absolute { \tempo "Andante" \grace { s16 s s s s s s } <e' gis' e''>1\> | <e' fis' cis''>1\! |
 r2 b'8[_\markup\italic "dolce legato" ais' gis' fis'] | << { dis''4\arpeggio cis''8[ b'] } \\ { dis'4\arpeggio dis' } >> }
lower = \absolute { \grace { \override Beam.damping = #10000 cis,16[ gis, cis gis b \change Staff = "up" e' gis'] \change Staff = "down" \revert Beam.damping }  <cis, gis, cis gis b>1 | <fis, ais>1 | R1 | b,,8[ fis^( b fis)]  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" \with { \consists Span_arpeggio_engraver } { \set Staff.connectArpeggios = ##t \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
