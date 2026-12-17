\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 278\pt }
global = { \key a \major \time 3/4 \omit Staff.TimeSignature }
\score { \new StaffGroup \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \bar ".|:" fis''4 b'4. b''8 | gis''4. fis''8 e''4 | a''8([ gis'') fis''( gis'') e''( fis'')] | dis''4. cis''16([ dis''] cis''4) }
 \new Staff { \global dis''4 fis''4. fis''8 | b'2 gis''4 | fis''8([ e'') dis''( e'') cis''( dis'')] | bis'2 cis''4 }
 \new Staff { \global \clef bass b4 dis' b | e'2 e4 | fis2 fis4 | gis2 cis4 }
>> }
