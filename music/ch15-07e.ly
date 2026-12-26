\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 511\pt }
global = { \key f \major \time 3/4 \partial 4 }
upper = \absolute { \bar ".|:" c'4\p | a'8([ g' a' f' g' a'] | bes'8[ a' bes' g' a' bes'] | c''8[ b'! c'' d'' c'' bes'!] | a'8[ g' a' bes' a' f']) | << { a'4( c'' f'') | g'( bes' f'') | r f''( e'') | r d''( c'') } \\ { a'2. | g' | g' | f'2 e'4 } >> }
lower = \absolute { r4 | f4( a c' | d' g f | e g c' | f a c') | a,8([ gis, a, f, g,! a,] | bes,8[ a, bes, g, a, b,!] | c8[ b,! c a, b, cis] | d8[ a, b,! g, c! fis,]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
