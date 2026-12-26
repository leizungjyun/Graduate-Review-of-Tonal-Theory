\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 590\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { g''4~ g''16([ fis'' g'' fis''] g''2) | g''2 s } \\ { d''8.([ c''16] c''4) c''16([ b' c'' b'] c''[ b' c'' cis''] | d''8.[_\markup \italic "cresc." f''32 e''] d''4)^~ d''16[ cis'' d'' <cis'' e''>] <d'' f''>[ <e'' g''> <f'' a''> <d'' f''>] } >> | <c''! e''>4\f <g'' c''' e''' g'''>^\markup \italic "ten." <d' a' d''>\sf <f'' a'' d''' f'''>^\markup \italic "ten." | <e'' c''' e'''>4.\p <g'' e''' g'''>8(\< <g'' e''' g'''>[ <f'' d''' f'''> <e'' c''' e'''> <d'' b'' d'''>])\! }
lower = \absolute { \repeat unfold 8 { <e g c'>8 } | \repeat unfold 6 { <b, f g>8 } <g, b, g>8[ <g, b, g>] | <c, g, c>4\sustainOn <c' e' g'>\sustainOff <f, d f>\sustainOn <f a d'>\sustainOff | <g, c e g>8[\sustainOn <g c' e'> <g c' e'> <g e' g'>]( <g e' g'>[\sustainOff <g d' f'> <g c' e'>) <fis, fis g>] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
