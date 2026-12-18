\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 552\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <fis' a' d''>4.\fermata r8 r d'' | \acciaccatura d''8 c''!4 c''8 \acciaccatura c''8 b'4 b'8 | a'4.~ a'4 a'8 | b'4 b'8 \acciaccatura d''8 c''8[ b' c''] | d''4 r8 r r e'' | \acciaccatura e''8 g'4 g'8 \acciaccatura b'8 a'8[ g' a'] | g'4 r8 r4 r8 \bar "|." }
lower = \absolute { <d fis a d'>4._\fermata r4 r8 | d8[ fis a] d[ g b] | d[ fis a] d[ fis a] | g[ b d'] g[ a c'] | g[ b d'] c[ e a] | d8[ g b] d[ fis c'] | g[ b d'] g4 r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
