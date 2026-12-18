\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 550\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { s2. | g'16([ \p a' b' c'' d''8]) d''[ d'' dis''] | e''16([ dis'' e'' fis''] g''8)-! g''[ g'' g''] | g''16[ fis'' g'' a'' b''8] b''16[ a'' b'' c''' d'''8] | \afterGrace a'2.\startTrillSpan { fis'16[\stopTrillSpan g'] } }
lower = \absolute { << { fis16[ g fis e fis g] a[ b \change Staff = "upper" \stemDown c'\> d' e' fis'\!] } \\ { <d, d>4. <c, c> } >> | <b,, b,>8 r r r4 \clef treble <b g'>8 | <c' g'>8 r r r4 <cis' bes'>8 | <d' b'!>8 r r r4. \clef bass | r8 <d fis>[ <d fis>] <d fis>[ <d fis> <d fis>] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff = "upper" { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
