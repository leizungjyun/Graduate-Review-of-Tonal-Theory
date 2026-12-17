\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 410\pt }
global = { \key f \minor \time 2/2 \partial 4 }
upper = \absolute { c'4-.\p | f'-. as'-. c''-. f''-. | as''4.( \tuplet 3/2 { g''16[ f'' e''] } f''4)-. r | g'-. c''-. e''-. g''-. | bes''4.( \tuplet 3/2 { as''16[ g'' f''] } g''4)-. r }
lower = \absolute { r4 | R1 | r4 <f as c'>\p q q | <e g bes c'>4 r r2 | r4 <e g bes c'> q q }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
