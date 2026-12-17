\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 463\pt }
global = { \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { <d''' f'''>8_\markup \italic "dim." <d''' f'''>4 <c''' e'''>8-! |
d'''8-![\pp <d'' a''>-! <e'' g''>-!] <b' d'' g''>16[ g'] |
<g' e'' g''>2 | <f' d'' f''>4 <g' c'' e''> | << { d''4 c''~ | c'' b'8[ g''] } \\ { a'4 a' | g' g' } >> }
lower = \absolute { \clef treble g16[ g' a a'] b[ b' c' c''] |
f'[ c'' fis' c''] g'[ c''] \clef bass g8 |
\tuplet 3/2 { c8[ g e] } \tuplet 3/2 { c[ c' g] } |
\tuplet 3/2 { d[ b g] } \tuplet 3/2 { e[ c' g] } |
\tuplet 3/2 { f[ d' a] } \tuplet 3/2 { fis[ es' c'] } |
\tuplet 3/2 { g[ e'! c'] } \tuplet 3/2 { g'[ d' <b d'>] } }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
