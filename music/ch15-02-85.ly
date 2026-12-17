\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 468\pt }
global = { \time 3/4 \key e \minor \omit Staff.TimeSignature }
upper = \absolute { << { b'8([ c''\> b' g'] e'[ fis'\!]) | g'4(^\markup \italic "poco a poco più lento al Fine" fis'8[ e' fis' g'] | e'2) e'8(^\<[ fis'^\!] | a'8\arpeggio^\>[ g' fis' e'\!] fis'--[ g'--] | e'2) e'8(^\<[ fis'^\!]) } \\ { s2. | c'2. | r4 b2 | d'2.\arpeggio | r4 cis'2 } >> }
lower = \absolute { R2. | <a, e>2. | r4 <g, e>2 | <bes, e>2.\arpeggio | r4 <a, e>2 }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
