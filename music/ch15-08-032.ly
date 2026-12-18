\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 528\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { es''8([ a']) a'-.([ a'-.]) | <a' c''>4( bes'8) \bar ":|." bes8\f | f'8([ bes]) bes[ bes\trill] | f'8([ as!]) as[ as\trill] | g8([\sf\> bes es' g'])\! | << { f'8([\p as'! d' bes]) } \\ { bes4 as! } >> | <g bes es'>4 r16 g''([ f'' es'']) }
lower = \absolute { c'16[ f' es' f'] <f c'>[ f' es' f'] | <bes es'>4( <bes d'>8) \bar ":|." bes,8 | f8([ bes,]) bes,[ bes,\trill] | f8([ as,!]) as,[ as,\trill] | g,8([ bes, es g]) | << { as!8([ f]) f([ d]) } \\ { as,!4 bes, } >> | <es, es>8 \clef treble <es' g'>[ <es' g'>] r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
