\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 452\pt }
global = { \omit Staff.TimeSignature \time 9/4 }
upper = \absolute { << { e''4 e'' f'' dis'' e'' cis'' d''! c''! c'' \bar "||" e'' e'' es'' dis'' d''! cis'' c''! b' c'' } \\ { c''4 bes' a' a' g' g' f' f' e' \bar "||" c'' bes' a' a' gis' g'! fis' f'! e' } >> \bar "||"  }
lower = \absolute { << { g'4 g' f' fis' e' e' d' d' c' \bar "||" g' g' f' fis' e' e' d' d' c' } \\ { c4 c f b, e a, d g, c \bar "||" c c f b, e a, d g, c } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
