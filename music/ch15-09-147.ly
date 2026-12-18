\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 563\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { bes''8([ c'']) r4 bes''8([ d'']) r4 | bes''8([ es'']) r4 bes''8([ e''!]) r4 | bes''8([\f f'']) bes''([ fis'']) bes''([ g'']) es'''!([ a'']) | d'''8([\p\trill f''']) bes''([\trill d''']) g''([\trill bes'']) c''([\trill es'']) }
lower = \absolute { \clef treble << { r8 bes'8[ bes' bes'] r bes'[ bes' bes'] } \\ { s8 e'!8[ e' e'] s f'[ f' f'] } >> | << { r8 bes'8[ bes' bes'] r bes'[ bes' bes'] } \\ { s8 g'8[ g' g'] s ges'![ ges' ges'] } >> | << { bes'4 bes' bes' f' } \\ { f'4 d' es' c' } >> | << { f'4 \clef bass f bes g } \\ { bes4 d es es } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
