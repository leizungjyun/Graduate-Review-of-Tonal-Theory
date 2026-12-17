\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 425\pt }
global = { \key d \major \time 6/8 \partial 8 }
upper = \absolute { a8_\markup { "(" \dynamic f ")" } | d'8[ a d'] fis'[ d' fis'] | a'4 a'8 a'4 cis''16(\trill[ _\markup { "(" \dynamic mf ")" } b'32 cis''] | d''8) r e''16(\trill[ d''32 e''] fis''8) r a''16([ g'']) }
lower = \absolute { a,8 | d[ a, d] fis[ d fis] | a4 a8 a4 \clef treble <g' a'>8( | <fis' a'>) r <cis' a'>( <d' a'>) r <g e'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
