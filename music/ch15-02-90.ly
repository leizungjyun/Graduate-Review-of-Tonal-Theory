\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 472\pt }
global = { \time 3/4 \key e \minor \omit Staff.TimeSignature }
upper = \absolute { << { g'4( fis'8[ e' fis' g'] | e'2) e'8(\<[ fis'\!] | \override Script.padding = #1.2 a'8--\>[ g'-- fis'-- e'--\!] fis'--[ \slurDown \acciaccatura a' \slurNeutral g'--] | e'2.~)->_\markup \italic "rit." | e'2.\fermata } \\ { <g c'!>2. | r4 <e ais>2 | <a! dis'>2. | s2. | s2. } >>\bar "|." }
lower = \absolute { <c, g, e>2. | r4 <fis,, fis,>2 | <b,, b,>2. | << { r4 <a c'>2 } \\ { s4 <e,, e,>2~ } \\ { \voiceThree s4 f!4( fis) } >> | << { <g b>2. } \\ { <e,, e,>2._\fermata } >> }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
