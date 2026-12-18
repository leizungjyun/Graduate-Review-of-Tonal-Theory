\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 560\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { e''16([ a' f'' a' f'' a'] f''[ a' g'' a' a'' a'] | g''16[ a'' g'' f''] e''8)-! <d'' f''>16([ a' <c'' e''> g' <b' d''> f']) | <e' c''>4 r8 g''4.~\startTrillSpan | g''2.~ | g''2.  \stopTrillSpan }
lower = \absolute { <cis cis'>8([ <d d'>]) <d d'>-! <d d'>([ <e e'> <f f'>]) | <b, b>4( <c c'>8) f([ g g,] | c4) r8 \clef treble g8([ e' c'] | b8.[ c'16 d'8]) g([ f' d'] | c'8.[ d'16 e'8]) g[ g' e'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
