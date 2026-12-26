\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 410\pt }
global = { \key f \minor \time 2/2 \omit Staff.TimeSignature }
upper = \absolute { \acciaccatura c''8 as''4.\sf( \tuplet 3/2 { g''16[ f'' e''] } f''4)-. r | \acciaccatura c''8 bes''4.\sf( \tuplet 3/2 { as''16[ g'' f''] } g''4)-. r | <c'' f'' as'' c'''>2\arpeggio\ff bes''8([\> as'' g'' f'')\!] | \grace { e''16[ f'' g''] } f''4(\p e''!) r\fermata \bar "|."  }
lower = \absolute { \grace { s8 } r4 <f as c'> q q | r <g bes e'> q q | r <as c' f'> r <bes des' g'> | r <c' g'> r\fermata }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
