\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 535\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { d''16[ dis'' e'' f'' fis'' g''] a''[ g'' fis'' e'' d''! cis''] | \acciaccatura e''8 d''4\fermata cis''16[ d''] cis''[ d'' cis'' d'' e'' d''] | c''![ b' a' d'' cis'' d''] b'[ a' g' d'' cis'' d''] | a'[ g' fis' d'' cis'' d''] d'[ d'' fis' d'' a' d''] }
lower = \absolute { <e g a>2. | <d fis a>4_\fermata r8 r4 r8 | fis8( d'4)\sf g8( d'4)\sf | d8( d'4)\sf r4 r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
