\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 418\pt }
global = { \key f \major }
\score { \new StaffGroup \with { \remove Span_bar_engraver } <<
 \new Staff { \global a''2(\p g''16 f'' e'' f'' g'' f'' e'' d'') \bar ".|:" c''2( d''16 c'' b' c'' d'' c'' bes' a') | g'4.^( f'8 \stemDown e'[ f' f'' d'']) \stemNeutral | c''2( bes'4)-. r }

 \new PianoStaff <<
  \new Staff { \global \tempo "Allegro" a8(\p c' f' c' a c' f' c') | a( c' f' c' a c' f' c') | a( d' f' d' a d' f' d') | bes( d' g' d' bes d' g' d') }
  \new Staff { \clef bass \global f,1 f d g, }
 >>
>> }
