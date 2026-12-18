\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 564\pt }
global = { \key c \minor \time 3/4  }
upper = \absolute { r4\f c''4.. es''16 | d''8-. r g'4. \tuplet 5/4 { g'32([ a'! b'! c'' d''] } | e''!8-.) r e''4.. g''16 |
f''8-. r f'4. c''32([ d'' e''! f''] | fis''8-.) r fis'4. c''32([ d'' es'' f''] | g''8-.) r <g' c'' f''! as''>2\sf |
r8. as'16\p f'8 r g' r | c'8 r r4 r \bar "||"  }
lower = \absolute { <c es g>2. | <b,! d g> | <bes,! c e! g> | <a,! c f> | <as,! c es fis> | <g, c es g>8 r <f,! as, c f!>2( | r8. as,16) f,8 r g, r | c8 r g, r c, r \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
