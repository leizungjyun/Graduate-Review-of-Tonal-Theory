\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 404\pt }
global = { \key bes \major \omit Staff.TimeSignature\time 2/4 }
upper = \absolute { bes8.\trill[\p c'32 d'] \tuplet 3/2 8 { bes16([ a c' bes a es']) | c'([ bes d' c' bes f']) } d'8 r | \tuplet 3/2 8 { g'16[\f c'' es'' c'' es'' g''] } \acciaccatura g''8 f''16[ es''32 d''] \acciaccatura d''8 c''16[ bes'32 a'] | bes'4 r \bar "||"  }
lower = \absolute { <bes, d>4 <c es> | <d f> r | <es g c'>4\arpeggio << { d'8[ es'] } \\ { f4 } >> | <bes d'>4 r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
