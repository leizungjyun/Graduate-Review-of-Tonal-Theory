\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 453\pt }
global = { \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff e'2. | R2. | g'2^\p g'8. g'16 | a'2 a'4 | b'4.( b'8^\prall[ a']) b' | c''2 r8 g' }
 \addlyrics { heim! Gross ist der Män -- ner Trug und List, vor }
 \addlyrics { \override LyricText.font-shape = #'italic home! Great is the deceit and guile of man }
 \new PianoStaff <<
 \new Staff = "high" \new Voice = "harp" { \global \change Staff = "low" \stemUp e8^([\p g \change Staff = "high" c' e']) r e'8  | \change Staff = "low" \stemUp e8^([ g \change Staff = "high" c' e']) r e'8  | \change Staff = "low" \stemUp e8^([ g \change Staff = "high" c' e']) r e'8  | \change Staff = "low" \stemUp f8^([ a \change Staff = "high" c' f']) r f'8  | \change Staff = "low" \stemUp g8^([ b \change Staff = "high" d' g']) r g'8  | \change Staff = "low" \stemUp e8^([ g \change Staff = "high" c' e']) r e'8  }
 \new Staff = "low" \new Voice = "left" { \clef bass \global \stemDown <c, g,>8_([\sustainOn c e g c']) r | <c, g,>8_([ c e g c']) r | <c, g,>8_([ c e g c']) r | <c, a,>8_([ c f a c']) r | <c, g,>8_([ d g b d']) r | <c, g,>8_([ c e g c']) r }
 >>
>> }
