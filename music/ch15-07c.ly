\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 511\pt }
global = { \key f \minor \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { bes'4 r <a'! des''>8([ c'']) | bes'4 r <a'! des''>8([ c'']) | bes'4 r des''8(\ff[ c''] | bes'8[ c'' des'' c'' bes' c''] | bes'8[ as'! g' as' g' f'] | e'!8[ f' g' f' as' b!] | c'4-.) r r\f | r4 r e''!4\sf | f''4( as'') \afterGrace c'''4\trill { bes''16[ c'''] } }
lower = \absolute { <bes des'>4 r <f es'> | <bes des'>4 r <f es'> | <bes des'>4 r des'8([ c'] | bes8[ c' des' c' bes c'] | bes8[ as! g as g f] | e!8[ f g f as b,!] | c4-.) c' \clef treble <c' as'> | <des' bes'>4( <bes g'>) <bes g'> | <c' as'>4( <as f'>) \clef bass <f as> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
