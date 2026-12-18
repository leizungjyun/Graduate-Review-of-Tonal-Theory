\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { c''4.(\sf bes'!8) | a'8([ a'' b'! b''!] | c''8 c'''4\sf bes'!8) | a'8([ a'' b'! b''!] | c''8[ c''' cis'' cis''']) | d''8(\p[ g' fis' g']) }
lower = \absolute { d16([ d' gis d'] a[ d' g! d']) | d16([ d' fis d'] d[ d' gis d']) | d16([ d' gis d'] a[ d' g! d']) | d16([ d' fis d'] d[ d' gis d']) | <d a d'>4\arpeggio r | r8 <bes d'>([ <a c'> <g bes>]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
