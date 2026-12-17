\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 463\pt }
global = { \key d \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { fis''4( d'') cis'' | d'' fis'' a''8.[ g''16] | fis''4( d'') cis'' | d'' fis'' d'''8.[ c'''!16] |
 b''4 g b'' | g''8[ e'' a'' g'' fis'' e''] | fis''[ a'' fis'' d'' e'' cis''] | d''2\fermata \bar ":|."  }
lower = \absolute { r4 r a8.[ g16] | fis4( d) cis | d fis a8.[ g16] | fis4( d) fis |
 g8[ g, g fis e d] | cis2 cis'4 | d' fis a | d2\fermata }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
