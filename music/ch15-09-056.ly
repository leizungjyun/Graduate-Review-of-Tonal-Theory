\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 545\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { f'''16[ e'''! d''' c'''] bes''[ a'' g'' f''] d'''[ c''' bes'' a''] g''[ f'' e''! d''] | c''8[ c''' c''' c'''] c'''16[ a'' f'' c''] f''[ c'' a' f'] | \afterGrace 15/16 g'1\startTrillSpan { f'16[ g']\stopTrillSpan } }
lower = \absolute { <a, a>4 r <bes, bes> r | c16[ a f a] c16[ a f a] c16[ a f a] c16[ a f a]  | c16[ bes e! bes] c16[ bes e bes] c16[ bes e bes] c16[ bes e bes]  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
