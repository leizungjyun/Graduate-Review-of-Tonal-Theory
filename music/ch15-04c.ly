\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 480\pt }
global = { \key d \major \time 4/4 \once \omit Staff.TimeSignature }
upper = \absolute { d'2(\trill \tuplet 10/8 { d'16[ e' d' cis' d' fis' d' \change Staff = "down" a fis d]) } \change Staff = "up"  | \bar "||" \time 6/4 r2.\pp \clef bass <fis d'>4(\> <e cis'>2)\! | r2._\markup \italic "dim." << { <d' f'!>4 <cis' e'>2 } \\ { a2. } >> | r2. \clef treble \afterGrace c'!2.\trill( { b16[ c']) } \bar "||" \key f \major }
lower = \absolute { d,4.( a,8 d4) r | \time 6/4 << { \afterGrace a,2.(\trill { gis,16[ a,)] } a,2.\repeatTie | \afterGrace a,2.(^\markup \center-column { \musicglyph "accidentals.flat" \musicglyph "scripts.trill" } { gis,16[ a,)] } a,2.\repeatTie | \afterGrace a2.(^\markup \center-column { \musicglyph "accidentals.flat" \musicglyph "scripts.trill" } { gis16[ a)] } a2.\repeatTie } \\ { d,1. | d,1. | d2.( c!) } >>\key f \major }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
