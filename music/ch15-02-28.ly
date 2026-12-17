\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 475\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { << { gis''8(^\markup \bold "Molto più vivo" \pp _\markup \italic "una corda"[ ais''16 b''] gis''8.[ b''16] fis''8.[ ais''16] | gis''8.[ b''16] fis''8.[ ais''16] gis''4) | dis''8([ eis''16 fis''] dis''8.[ fis''16] cis''8.[ eis''16] | dis''4-.) dis''2-- } \\ { e''2 cis''4 | e'' cis'' e'' | b'2 gis'4 | b' b'2 } >> }
lower = \absolute { \clef treble b'8([ e' b' e' b' e'] | b'8[ e' b' e' b' e']) | fis'8([ b fis' b fis' b] | fis'8[ b fis' b fis' b]) }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
