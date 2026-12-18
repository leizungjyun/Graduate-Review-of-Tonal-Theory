\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 557\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { b''16([ d'' g'' d'' d''' d''] c'''[ d'' a'' d'' d''' d''] | b''[ d'' g'' d'' d''' d''] c'''[ d'' a'' d'' d''' d'']) | b''4.\trill c'''\trill | b''4.\trill c'''\trill | b''\trill a''\trill }
lower = \absolute { g4-! \clef treble b'8( a'[ fis' d'] | g'4)-! \clef bass b8( a[ fis d]) | g8([ b d']) fis([ a d']) | g8([ b d']) fis([ a d']) | g8([ b d']) g([ a d']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
