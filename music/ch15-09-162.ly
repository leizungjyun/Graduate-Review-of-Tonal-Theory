\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 575\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { es'''16^([ d''' es''' d'''] es'''[ des'''! c''' bes''] a''[ bes'' c''' bes''] a''[ g'' f'' es'']) | d''!8-![ d''-!] r bes' a'([ bes' c'' d'']) | es''8-![ es''(\trill f'' g'']) << { g''8^([ f'']) } \\ { es''8_([ d'']) } >> r <es' a'> | <es' c''>2_( <d' bes'>4) \bar ":|." }
lower = \absolute { \clef treble g'8([ bes) ges'!( bes)] f'([ bes) a'( bes)] | bes'8-! \clef bass bes([ a bes] c'[ bes a as!]) | g4 es f f | bes4 f bes, \bar ":|." }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
