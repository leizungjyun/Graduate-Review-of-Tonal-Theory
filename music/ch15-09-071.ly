\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 540\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { f'4 r r16 f'16[ g' as'!] bes'[ c'' d'' e''!] | f''16[ c'' as''! g''] f''[ c'' as'' g''] f''[ g'' es''! f''] d''[ es'' c'' d''] | b'!8 f'''4 es'''! d''' c'''8 }
lower = \absolute { f16[ c' as! c'] f16[ c' as c'] f16[ c' as c'] f16[ c' as c']  | f16[ c' as! c'] f16[ c' as c'] f16[ c' as c'] f16[ c' as c']  | g16[ f' d' f'] g16[ f' d' f'] g16[ f' d' f'] g16[ f' d' f']  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
