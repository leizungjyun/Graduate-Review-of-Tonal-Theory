\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 560\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { f''8-.[ g''-. a''-. bes''-.] b''!8[\f c''' b'' c'''] | <d'' d'''>2\p <e'! e''!> | <bes'! bes''!>2( <a' a''>) | a''16([ g'' bes'' a''] c'''[ bes'' a'' g'']) f''4( e''!) }
lower = \absolute { a16[ c' e! c'] f[ c' g c'] gis[\f c' a c'] gis[ c' a c'] | r8 bes(\p[ a bes]) r c'([ b! c']) | r8 cis'([ b! cis']) r d'([ cis' d']) | r4 \clef treble << { g'4 a' bes' } \\ { bes!4 c' s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
