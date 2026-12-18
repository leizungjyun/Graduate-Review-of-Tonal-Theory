\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 568\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <g' g''>4. f'''16([ d''' b''8)-. b''-.] | c'''16([ e''' c''' g'' c''' g''] a''[ c''' a'' f'' a'' f'']) | e''16([ g'' e'' c'' e'' c''] d''[ f'' d'' b' d'' b']) | c'''16([ e''' c''' g'' c''' g''] a''[ c''' a'' f'' a'' f'']) }
lower = \absolute { d16([ b g b g b] d[ b g b g b]) | e16([ c' g c' g c'] f[ c' a c' a c']) | g16([ e' c' e' c' e'] g[ d' b d' b d']) | e16([ c' g c' g c'] f[ c' a c' a c']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
