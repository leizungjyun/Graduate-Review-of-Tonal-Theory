\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 560\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { b'16([ e' c'' e' c'' e'] c''[ e' d'' e' e'' e']) | e''([ a' f'' a' f'' a'] f''[ a' g'' a' a'' a']) | g''16([ a'' g'' f''] e''8)-! <d'' f''>16([ a' <c'' e''> g' <b' d''> f']) | <e' c''>4 r8 e''16([ c'' g'8)-. g'-.] }
lower = \absolute { gis8([ a]) a-! a([ b c']) | <cis cis'>([ <d d'>]) <d d'>-! <d d'>([ <e e'> <f f'>]) | <b, b>4( <c c'>8) f([ g g,]) | c16([ g e g e g] c4) r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
