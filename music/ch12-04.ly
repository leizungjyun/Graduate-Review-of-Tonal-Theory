\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 245\pt }
global = { \key f \major }
upper = \absolute { << { a'4 bes' c'' d'' | d'' cis'' d''2 } \\ { f'4 f' f' f' f' e' f'2 } >> \bar "|." }
lower = \absolute { << { c'4 bes a f a2 a } \\ { f4 d a, bes, a,2 d } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
