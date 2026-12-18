\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 554\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { bes'4 r r2 | es''8([\fp c'') a'-! a'-!] es''8([\fp c'') a'-! a'-!]  | bes'8-![ c''-! d''-! es''-!] e''!([\f f'') e''( f'']) }
lower = \absolute { \clef treble bes16[ f' e'! f'] g'[ f' e' f'] es'![ f' d' f'] c'[ f' bes f'] | a16[\fp f' c' f'] es'[ f' es' f'] a16[\fp f' c' f'] es'[ f' es' f']  | d'16[ f' a f'] bes[ f' c' f'] cis'[\f f' d' f'] cis'[ f' d' f'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
