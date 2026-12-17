\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 434\pt }
global = { \key d \major \time 2/2 \partial 2 }
upper = \absolute { a'4\p a' | d''2 cis''8([ d'' e'' fis'']) | g''([ e'']) g''([ e'']) d''([ cis'' b' a']) | a''8([ fis'' a'' fis'']) b''([ g'' b'' g'']) }
lower = \absolute { r2 \clef treble d'8([ a' fis' a']) b([ fis' d' fis']) | g([ e' b e']) a([ g' e' g']) | d'8([ a' fis' a']) g([ e' b e']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
