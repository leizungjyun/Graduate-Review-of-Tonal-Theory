\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 465\pt }
global = { \time 3/4 \key e \minor \omit Staff.TimeSignature }
upper = \absolute { << { e'2 e'8([ fis'] | g'4 fis'8[ e' fis' g'] | e'2) e'8(^\<[ fis'^\!] | \override Script.padding = #1.2 a'8--\arpeggio^\>[ g'-- fis'-- e'--\!] fis'--_\markup \italic "poco rit."[  \slurDown \acciaccatura a' \slurNeutral g'--] | e'2.~\> | e'2.)\fermata\! } \\ { r4 cis'2 | <g c'!>2. | r4 <e ais>2 | <a! dis'>2.\arpeggio | s2. | s2. } >> \bar "||" \key e \major }
lower = \absolute { r4 <a, e>2 | <c, g, e>2. | r4 <fis,, fis,>2 | <b,, b,>2.\arpeggio | << { r4 <a c'>2 } \\ { s4 <e,, e,>2~ } \\ { \voiceThree s4 f!4_>( fis) } >> | << { <g b>2. } \\ { <e,, e,>2._\fermata } >> \bar "||" \clef treble \key e \major }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
