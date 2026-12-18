\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 528\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { <f' bes' d'' f''>4. g''16([ f'']) es''8-![ d''-! c''-! bes'-!] | << { bes'8([ g'']) g''4(~ g''8[ f'']) a''([ bes''~] | bes''8)[ c''( d'') bes''~] bes''[ c''( d'') bes''] } \\ { s4 bes'4 s2 | s1 } >> | f''4( e''!8[ es''!]) d''-![ d''( es'' f'']) }
lower = \absolute { bes,4 bes r2 | r4 <es es'>2( d'4) \clef treble  | <e'! g'>4( f') <e' g'>( f') | <g' bes'>4( <a' c''>) bes' r \clef bass  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
