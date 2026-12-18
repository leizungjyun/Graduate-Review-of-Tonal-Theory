\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 527\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { f''!4( es'') r16 es''([ d'' es''] f''[ es'' d'' es'']) | bes''4( a'') r16 a''([ g'' a''] bes''[ a'' g'' a'']) | f'''4( es''') r16 es'''([ d''' es'''] f'''[ es''' des'''! c''']) }
lower = \absolute { \clef treble r8 <c' f'! a'>[ <c' f' a'> <c' f' a'>] <c' f' a'>4 r | r8 <f' c'' es''>[ <f' c'' es''> <f' c'' es''>] <f' c'' es''>4 r | r8 f'([ c'' es'']) ges'!2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
