\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 475\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { << { cis'''8([ dis'''16 e'''] cis'''8.[ e'''16] b''8.[ dis'''16] | cis'''8.[ e'''16] b''8.[ dis'''16] cis'''4) | gis''8([ ais''16 b''] gis''8.[ b''16] fis''8.[ ais''16] | gis''4-.) gis''2-- } \\ { a''2 fis''4 | a'' fis'' s4 | e''2 cis''4 | e'' e''2 } >> }
lower = \absolute { \clef treble e''8([ a' e'' a' e'' a'] | e''8[ a' e'' a' e'' a']) | b'8([ e' b' e' b' e'] | b'8[ e' a' e' b' e']) }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
