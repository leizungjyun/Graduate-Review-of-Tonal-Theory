\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 508\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { << { \tuplet 6/4 { cis'''16(_>\fp[ dis''' e''' dis''' e''' dis'''] }  cis'''8[ e'''16 dis'''] b''8[ e'''16 dis'''] | cis'''8[ e'''16 dis'''] b''8[ e'''16 dis'''] cis'''4-.) | \tuplet 6/4 { gis''16(->\fp[ ais'' b'' ais'' b'' ais''] }  gis''8[ b''16 ais''] fis''8[ b''16 ais'']) } \\ { a''2 fis''4 | a'' fis'' s4 | e''2 cis''4 } >> }
lower = \absolute { \clef treble e''8([ a' e'' a' e'' a'] | e''8[ a' e'' a' e'' a']) | b'8_([ e' b' e' b' e']) }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
