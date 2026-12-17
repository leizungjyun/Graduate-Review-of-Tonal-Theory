\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 375\pt }
global = { \key bes \major  }
upper = \absolute { f''2 e''8([ f'' e'' f'']) | g''8([ f'' es''! d'']) d''4 f''8. d''16 | bes'8 r bes' r f' r f' r | bes'4.(^\turn c''16 d'') c''8([ d'' es'' e''!]) }
lower = \absolute { << { d'2 cis'8([ d' cis' d']) | es'!([ d' c'! bes]) bes4 r | d8[ f d f] es[ f es f] | d[ f d f] f,4 r } \\ { bes4 bes bes bes | bes r r2 | bes,2 <a, c> | bes, s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
