\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 359\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { c''4 d'' e'' c'' | b'2 c'' \bar "||" c''4 d'' e'' c'' | b'2 c'' } \\ { g'4 b' c'' g' | g' f' e'2 g'4 b' g' g' | g'2 g' } >> \bar "||"  }
lower = \absolute { << { g'4 f' g' e' d'2 c' g'4 f' g' e' d'2 c' } \\ { e4 d c e g2 c e4 d c e g4 f e2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
