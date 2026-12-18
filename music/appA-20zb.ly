\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 566\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { e''16([ g'' e'' c'' e'' c''] d''[ f'' d'' b' d'' b']) | c''8-![ g''16( a'' b'' g''] c'''8) g'16([\ff f' e' d'] | c'8)-! g''16([ a'' b'' g''] c'''8) g'16([ f' e' d'] | c'4.) <c' e' g'> | <c' e' g' c''>2. \bar "|."  }
lower = \absolute { g16([ e' c' e' c' e'] g[ d' b d' b d']) | c'4 r8 r g16([ f e d] | c4) r8 r g16([ f e d] | c8[ e g] c'[ g e] | c2.) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
