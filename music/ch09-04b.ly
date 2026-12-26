\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 369\pt }
global = { \key d \minor \time 2/4\omit Staff.TimeSignature }
upper = \absolute { <a c'! f'>4^( <c' g' c''!>) | << { bes'8([ a'16. gis'32] a'8[ b'!8)] } \\ { <c' f'>4 s8 <f' a'>8 } >> | << { <a' c''>4(_\markup \italic "cresc." gis') } \\ { e'4 <d' e'> } >> | << { a'8 s8 s4 } \\ { <c' e'>8 s s4 } >> \bar "|." }
lower = \absolute { f,16[ f c f] e,[ e c e] | f,[ f c f] f,[ f d, d] | e,[ e a, e] e,[ e b,! e] | a,,8 r r4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
