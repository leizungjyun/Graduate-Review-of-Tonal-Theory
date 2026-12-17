\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 475\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { << { gis''4-. gis''2-- | b''8([ cis'''16 dis'''] b''8[ dis''']) a''!8([ cis'''] | e'''[ gis'''] fis'''[ dis'''] b''8) s8 | dis'''8([ eis'''16 fisis'''] dis'''8[ fisis''']) cis'''16([ dis''' eis''' fisis''']) } \\ { e''4 e''2 | fis''2 a''4->~ | a''2 fis''8 r | ais''2 cis'''4\laissezVibrer } >> }
lower = \absolute { \clef treble b'8[ e' b' e' b' e'] | <b' dis''>2 <fis' cis'' e''>4->~ | <fis' cis'' e''>2 <b' dis''>8 r | <dis'' fisis''>2 <ais' eis'' gis''>4\laissezVibrer }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
