\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 475\pt }
global = { \time 3/4 \key e \minor \omit Staff.TimeSignature }
upper = \absolute { << { a'8(\arpeggio^\>[ g' fis' e'\! fis'-- g'--] | e'2) e'8([ fis'] | g'4 fis'8[ e' fis' g'] | e'2) e'8(^\<[ fis'^\!] | \override Script.padding = #1.2 a'8--\arpeggio^\>[ g'-- fis'-- e'--\!] fis'--[ \slurDown \acciaccatura a' \slurNeutral g'--]) } \\ { d'2.\arpeggio | r4 cis'2 | <g c'!>2. | r4 <e ais>2 | <a! dis'>2.\arpeggio } >> }
lower = \absolute { <bes, e>2.\arpeggio | r4 <a, e>2 | <c, g, e>2. | r4 <fis,, fis,>2 | <b,, b,>2.\arpeggio }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
