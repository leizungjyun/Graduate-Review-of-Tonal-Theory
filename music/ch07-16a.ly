\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 328\pt }
global = { \key g \minor \time 3/4 \partial 16*5 }
upper = \absolute { \tempo "Allegretto" d''16 d''8.^\markup \center-column { \musicglyph "scripts.turn" \tiny \sharp }[ g''16] | g''4 fis''8.[ d''16] d''8.^\markup \center-column { \musicglyph "scripts.turn" \tiny \sharp }[ bes''16] |
 bes''4( a''8.)[ d''16] d''8.[ es''16] |
 es''4( c''8)[ c'''8] \appoggiatura d'''16 c'''8[ bes''16 a''] | << { g''4( fis'') r4 } \\ { bes'4( a') s4 } >> }
lower = \absolute { r16 <g bes>4 | <d a>2 <g bes>4 |
 << { g4 fis } \\ { d2 } >> \clef treble << { g'4~ | g'4 a' } \\ { bes4 | c'2 } >> r4 \clef bass  d'2 r4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
