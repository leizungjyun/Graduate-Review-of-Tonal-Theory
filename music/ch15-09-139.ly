\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 523\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { <g' g''>2\p <a a'> | <es''! es'''!>2( <d'' d'''>) | d'''16([ c''' es''' d'''] f'''[ es''' d''' c''']) bes''4( a'') | r8 bes''([ a'' bes'']) r as''!([ g'' as'']) }
lower = \absolute { r8 es([ d es]) r f([ e! f]) | r8 fis([ e! fis]) r g([ fis g]) | r4 \clef treble << { c''4 d''( es'') } \\ { es'4 f'2 } >> | <bes' d''>2 <bes' d''> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
