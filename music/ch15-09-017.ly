\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 515\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { a''8([ g'']) r g'' g''([ f'']) r f'' | e''!16[ f'' e'' c''] f''[ g'' f'' c''] g''[ a'' g'' c''] a''[ bes'' a'' c''] | bes''8-![ bes''-!] r g'' bes''([ a'') g''-! f''-!] }
lower = \absolute { bes8([ d' bes d']) b!([ d' b d']) \clef treble  | c'4( d' e'! f') | g'8([ c'' e'! c''] f'[ c'' d' c'']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
