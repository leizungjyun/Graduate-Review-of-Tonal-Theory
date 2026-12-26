\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 540\pt }
global = { \key f \minor \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { des'''4(\sf bes'') \afterGrace bes''4\trill { as''16[ bes''] } | c'''4(\sf as'') \afterGrace as''4\trill { g''16[ as''] } | bes''4(\sf g'') \afterGrace g''4\trill { f''16[ g''] } | as''4( f'') f''\sf | f''2(\p \acciaccatura as''8 <e''! g''>4) | f''4 r es''!8(\pp[ des'']) | f'2( \acciaccatura as'8 <e'! g'>4) | f'4 r r | s2.\pp | s2\bar ":|." \key f \major }
lower = \absolute { <e! g>4( <g bes>) <g bes> | <f as>4( <as c'>) <as c' f'> | <g bes e'!>4( <bes des' e'>) <bes des' e'> \clef treble | << { f'4 as' as' } \\ { <b! d'!>2 <b d'>4 } >> | <c' as'>2 <c' bes'!>4 | <f' as'>4 r r \clef bass | <c bes>2 <c c'>4 | <f as>4 r r | <c, c e! g c'>2. | <f, f>4 r\key f \major }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
