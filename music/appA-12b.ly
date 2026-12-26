\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 552\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { \acciaccatura e''8 g'4 g'8 \acciaccatura b'8 a'8[ g' a'] | g'4 r8 r r d'' | gis'4 gis'8 e''4 d''8 | \acciaccatura d''8 c''8.[ c''16 c''8] r r c'' | fis'4 fis'8 d''4 c''8 | \acciaccatura c''8 b'8.[ b'16 b'8] r r g' | cis''4 cis''8 \acciaccatura d''8 cis''8[ b' cis''] }
lower = \absolute { \grace s8 d8[ g b] d[ fis c'] | g[ b d'] g4 r8 | e8[ b d'] e[ b d'] | e[ a c'] e[ a c'] | d[ a c'] d[ a c'] | d[ g b] d[ g b] | e[ g a] e[ g a] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
