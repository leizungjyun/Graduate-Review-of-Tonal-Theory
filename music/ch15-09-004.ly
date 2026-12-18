\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 515\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { \slurUp \tieUp \stemUp <a' c''>4( <bes' d''>) r8 f''16([ e''!] g''[ f'' es''! d'']) | \slurUp \tieUp \stemUp d''8( c''4 bes'8) d''8( c''4 a'8) | << { bes'16([ c'' bes' a'] bes'[ c'' d'' es''] e''![ f'' e'' f''] g''[ f'' es''! d'']) } \\ { <d' f'>4 r r2 } >> }
lower = \absolute { \slurDown \stemDown r8 bes([ \change Staff = "up" d' f']) d'([ \change Staff = "down" bes \change Staff = "up" d' f']) \change Staff = "down"  \stemNeutral  | \slurDown \stemDown \change Staff = "up" es'8([ g' d' f']) es'([ g' c' es']) \change Staff = "down"  \stemNeutral  | s1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
