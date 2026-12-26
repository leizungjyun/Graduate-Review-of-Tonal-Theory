\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 511\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { dis'''8-.[ gis'''16( e'''!] cis'''8-.)[\> fis'''!16( dis'''] b''8-.)[ e'''16( cis'''] | a''!8-.)[ dis'''16( b''] gis''8-.)[ cis'''16( a''] fis''8-.)[\! b''-.] | << { \tuplet 6/4 { gis''16^\fermata^\markup \translate #'(-5 . 0) \italic "poco"(->\fp[ ais'' b'' ais'' b'' ais''] }  gis''8[ b''16 ais''] fis''8[ b''16 ais'']) } \\ { e''2 cis''4 } >> }
lower = \absolute { \clef treble r4 r r8 gis''-. | cis''8-.[ fis''-.] b'-.[ e''-.] a'-.[ dis''-.] | b'8_([ e' b' e' b' e']) }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
