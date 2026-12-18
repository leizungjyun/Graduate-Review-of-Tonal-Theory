\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 548\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { e''!16[ c'' b''! c'''] f''[ c'' b'' c'''] g''[ c'' b'' c'''] a''[ c'' b'' c'''] | bes''!8-![ bes''-!] r g''\trill bes''([ a'') g''-! f''-!] | e''!16[ c''' g'' e''] c''[ g' e'! c'] r2 }
lower = \absolute { \clef treble c'4( d' e'! f') | g'16[ c'' b'! c''] e'![ c'' b' c''] f'[ c'' b' c''] d'[ b' a' b'] | c'4 r \clef bass <c, c> r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
