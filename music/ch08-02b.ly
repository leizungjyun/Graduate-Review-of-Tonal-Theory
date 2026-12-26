\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 450\pt }
global = { \key f \major \omit Staff.TimeSignature \set Score.currentBarNumber = #5 }
\score { \new StaffGroup \with { \remove Span_bar_engraver } <<
 \new Staff { \global bes'4.( c''16 bes' a'8 bes' bes'' g'') | f''2( e''4)-. r | e''4.( f''16 e'') dis''8( e'' d'''! c''') | c'''2( bes''8 a'' g'' f'') | fis''8( g'') a'' bes'' b' c'' d'' e'' | f''!4 }

 \new PianoStaff <<
  \new Staff { \global bes8( d' g' d' bes d' g' d') | bes( e' g' e' bes g' e' bes) | g( bes e' bes g c' e' c') | a( c' f' c' a c' a d') | bes( d' bes d' g bes g bes) | \once \override Flag.stencil = #(lambda (grob) (ly:round-filled-box '(0 . 2) '(-0.45 . 0) 0)) a8 }
  \new Staff { \clef bass \global g1 c c2( bes,) a,2.( d4) bes,( g, c c,) f, }
 >>
>> }
