\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 369\pt }
global = { \key d \minor \time 2/4 }
upper = \absolute { <f a d'>4^(\p <a e' a'>) | << { g'8([ f'16. e'32]) } \\ { <a d'>4 } >> d'8([ <d' a' d''>] | <e' g' d''>8[ <f' a' d''>_\markup \italic "cresc." <e' bes' d''> <f' b' d''>]) | <f' a' d''>4^( _\( \p~ <e' a' cis''>8)\) r }
lower = \absolute { d,16-.[ d-. a,-. d-.] cis,-.[ cis-. a,-. cis-.] | d,-.[ d-. a,-. d-.] d,-.[ d-. f,-. f-.] | bes,[_\markup \italic "sempre stacc." bes a, a] g,[ g gis, gis] | a,[ a gis a] a,[ a g,! g!] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
