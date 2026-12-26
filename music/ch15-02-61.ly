\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 475\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { << { gis''8([ b''16 ais''!] fis''8[ b''16 ais''] gis''4-.) | \tuplet 6/4 { dis''16(_>\fp[ eis'' fis'' eis'' fis'' eis''] }  dis''8[ fis''16 eis''] cis''8[ fis''16 eis''] | dis''4-.) dis''2 } \\ { e''4 cis'' e'' | b'2 gis'4 | b' b'2 } >> }
lower = \absolute { \clef treble b'8_([ e' b' e' b' e']) | fis'8([ b fis' b fis' b] | fis'8[ b fis' b fis' b]) }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
