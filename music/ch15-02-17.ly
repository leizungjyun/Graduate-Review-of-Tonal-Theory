\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \time 3/4 \key e \minor \omit Staff.TimeSignature }
upper = \absolute { << { <b' dis'' fis''>4~ <b' dis'' fis''>8([ g'' fis''\< dis''] | b'8[ c''\> b' g']) e'([ fis'\!] | g'4 fis'8[ e' fis' g'] | e'2) e'8(^\<[ fis'^\!] | a'8\arpeggio^\>[ g' fis' e'\!] fis'--[ g'--]) } \\ { s2. | s2. | c'2. | r4 b2 | d'2.\arpeggio } >> }
lower = \absolute { <b fis'>4~ <b fis'>8 r r4 | R2. | <a, e>2. | r4 <g, e>2 | <bes, e>2.\arpeggio }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
