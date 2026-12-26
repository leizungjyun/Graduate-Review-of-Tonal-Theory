\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { f''8([ b'!]) b'-.^([ b'-.]) | c''4 r8 <a'! a''!>16([ <bes'! bes''!>]) | <c'' c'''>8(\f[ <fis' fis''>)] <fis' fis''>-.^([ <fis' fis''>-.]) | <g' g''>4(\> <a' a''>)\! | <c'' c'''>8(\p[ <bes' bes''> <a' a''> <g' g''>]) }
lower = \absolute { \clef treble d'16[ g' f' g'] <g d'>[ g' f' g'] | \clef bass c'16([ d' es' d'] c'[ bes! a! g]) | fis16[ d' a d'] c'[ d' a d'] | bes16[ d' g d'] fis[ d' a d'] | g16[ d' bes d'] es[ cis' g cis'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
