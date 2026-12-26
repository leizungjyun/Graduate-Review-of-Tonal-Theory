\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 530\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <g' g''>4. d''16^([ b' g'8)-. g'-.] | <c'' c'''>4.^( <bes' bes''> | <a' a''>16[ g'' f'' e'' d'' c''!] b'[ a' g' f' e' d'] | c'4) r8 e''16([ c'' g'8)-. g'-.] }
lower = \absolute { d16([ b g b g b] d4) r8 | e16([ c' g c' g c'] e[ cis' g cis' g cis'] | <f d'>4.) <g, g> | c16([ g e g e g] c[ g e g e g]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
