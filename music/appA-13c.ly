\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 530\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { r8 r gis'16[ b'] e''[ gis'' b'' gis'' e'' d''] | c''[ d'' e'' d'' c'' b'] a'[ b' c'' b' a' g'!] | fis'[ d' fis' a' d'' fis''] a''[ g''! fis'' e'' d'' c''] | b'[ c'' d'' c'' b' a'] g'[ a' bes' b'! c'' cis''] }
lower = \absolute { e16[ gis b e'] r8 <gis e'>4 r8 | <a e'>4 r8 r4 r8 | <d d'>4 r8 <fis d'>4 r8 | <g d'>4 r8 r4 r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
