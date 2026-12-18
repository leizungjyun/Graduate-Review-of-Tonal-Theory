\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 553\pt }
global = { \key c \minor \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { g16[\p_\markup \italic "leggiermente" c' es' g'] c''[ es'' g'' g''] g''[ g'' g'' g''] |
g''16[ d'' b'! g'] d'[ b! g g] g[ g g g] |
g16[ bes! des'! e'!] g'[ bes' des''! e''!] e''[ e'' e'' e''] | f''16[ c'' a'! f'] s2 }
lower = \absolute { r4 r \clef treble <c' es' g'>8 r |
<b! d' g'>8 r r4 \clef bass <b,! d>8 r |
<bes,! des! e!>8 r r4 \clef treble <bes! des'! g'>8 r |
<a! c' f'>8 r \clef bass c'16[ a! f f] << { f16[ f f f] } \\ { <a, c>8 s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
