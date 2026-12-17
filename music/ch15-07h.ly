\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 511\pt }
global = { \key f \major \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { a'8(\p[ g' a' f' g' a'] | bes'8[ a' bes' g' a' b'!] | c''8[ b'! c'' d'' c'' bes'!] | a'8[ g' a' bes' a' f']) | a'4( c'' f'' | d'' g' f' | e' g' c'' | f') r\bar ":|." }
lower = \absolute { f4( a c' | d' g f | e g c' | f a c') | a,8([ gis, a, f, g,! a,] | bes,8[ a, bes, g, a, b,!] | c8[ b,! c bes,! a, g,]) | f,4 f }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
