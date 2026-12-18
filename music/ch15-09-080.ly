\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 577\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { c'''8( bes''4 a''8~ a''16)[ g'' bes'' a''] \acciaccatura c'''8 bes''8[ a''16 g''] | fis''16[ d'' d''' cis'''] d'''[ cis''' d''' cis'''] d'''[ es''' c'''! d'''] bes''[ c''' a'' bes''] | g''16[ a'' f''! g''] es''[ f'' d'' es''] cis''8-![ bes''( a'' g'']) }
lower = \absolute { g16[ d' bes d'] f![ d' a d'] e![ d' g d'] es![ cis' g cis'] | <d d'>4 r r \clef treble << { fis'4^( } \\ { d'4_( } >> | << { g'4) } \\ { es'4) } >> r r \clef bass <es cis'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
