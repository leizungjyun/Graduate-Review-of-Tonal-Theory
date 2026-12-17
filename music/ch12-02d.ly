\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 461\pt }
global = { \key d \major \time 2/2 \omit Staff.TimeSignature }
upper = \absolute { r2 a'4\f a' | d''2 cis''8([ d'' e'' fis'']) | g''([\p  e'']) g''([ e'']) d''([ cis'' b' a']) | a''8([\f d''']) b''([ g'']) fis''([ a'']) g''([ <g' e''>]) | <g' e''>4( <fis' d''>) \bar ":|."  }
lower = \absolute { \clef treble R1 | d'8([ a' fis' a']) b([ fis' d' fis']) | g([ e' b e']) a([ g' e' g']) | <d' fis'>4 \clef bass <g e'> <a d'> <a cis'> | <d a d'>2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
