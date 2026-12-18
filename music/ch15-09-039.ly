\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 565\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { bes''8([\fp g'') e''!-. e''-.] bes''([\fp g'') e''-. e''-.] | f''8-.[ g''-. a''-. bes''-.] b''!([\f c''') b''( c''')] | bes''!8([\fp g'') e''!-. e''-.] bes''([\fp g'') e''-. e''-.] }
lower = \absolute { e!16[\fp c' g c'] bes[ c' bes c'] e[\fp c' g c'] bes[ c' bes c'] | a16[ c' e! c'] f[ c' g c'] gis[\f c' a c'] gis[ c' a c'] | es!16[\fp c' g! c'] bes[ c' bes c'] es[\fp c' g c'] bes[ c' bes c'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
