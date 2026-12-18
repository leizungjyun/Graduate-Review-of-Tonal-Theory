\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 517\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { gis''4 s8 s4. | b16[ d' e' d' b d'] b[ e' gis' e' b e'] | a[ e' a' e' a e'] e'[ g'! bes' g' e' g'] | d'[ g' b'! g' d' g'] d'[ fis' c'' fis' d' fis'] }
lower = \absolute { << { b16[ d' f'! d' b d'] b[ d' f'! d' b d'] } \\ { s4 r8 r4 <d, d>8 } >> | <gis,, gis,>4 <gis,, gis,>8 <d, d>4 <d, d>8 | <c, c>4. <cis, cis> | <d, d>4. d, }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
