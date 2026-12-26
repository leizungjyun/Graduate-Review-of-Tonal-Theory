\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 502\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { << { eis'''16([ fisis''' gis''' b'''] ais'''[ b''' ais''' fisis''']) dis'''8[ ais'''16( fisis'''] | dis'''8) eis'''16_([ cis''' ais''8)] ais'''16^([\< fisis''' dis'''8)] eis'''16_([ cis''' | ais''8)] ais'''16^([ fisis''' dis'''8)] eis'''16_([ cis''' ais''8)] ais'''16([\f fisis''']) } \\ { cis'''2\repeatTie ais''8 r | s2. | s2. } >> }
lower = \absolute { \clef treble <ais' eis'' gis''>2\repeatTie <dis'' fisis''>8 r | s2. | s2. }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
