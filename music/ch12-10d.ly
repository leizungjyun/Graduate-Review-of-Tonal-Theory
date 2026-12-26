\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 453\pt }
global = { \key f \major \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { g''8-.[ g''-.] g''8-.[ g'16( bes'] | \stemDown a'16[ c'' bes' a'] \stemNeutral g'_\markup \italic "cresc."[ f' e' f'] |
d'[ bes' d'' c''] bes'[ a' g' f'] | e'4--) r8 c''-. }
lower = \absolute { \repeat unfold 2 { e16[ c' e c'] } | f4 r | <bes, bes> r8 b( | c'8-.)[ g-.] c-. r \clef treble }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
