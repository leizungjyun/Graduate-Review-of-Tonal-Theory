\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 555\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { bes''4( a'') r16 es'''([ d'''! es''']) f'''([ es''' des'''! c''']) | bes''16([ a'' es''' d'''!] f'''[ es''' des'''! c'''] bes''[ a'' es''' d'''!] f'''[ es''' des'''! c''']) | bes''16([ a'' c''' b''!] d'''![ c''' bes''! a''] g''[ f'' g'' fis''] a''[ g'' f''! es'']) }
lower = \absolute { \clef treble r8 f'([ c'' es'']) ges'!2 | f'8 r << { <c'' es''>2 <c'' es''>4~ | <c'' es''>4 } \\ { ges'!4( f') ges'( | f') } >> r4 r2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
