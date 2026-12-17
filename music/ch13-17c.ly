\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 435\pt }
global = { \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble c''2.\f \grace { des''16([ c'' bes']) } c''4( | es''4) as'-. c''-. \grace { f'16([ es' des']) } es'4( |
as'4) c'-. es'-. c'8([ es']) | des'8-.[ es'-. c'-. es'-.] bes-.[ es'-. des'-. es'-.] |
c'([ es']) as'-. c''-. es''([ c'']) as'-. es'-.  }
 \new Staff { \global \clef treble es'1~\f | es'~ | es'2. as4-. | bes-. as-. g-. bes-. | as-. r4 r4 c'-. }
 \new Staff { \global \clef alto c'1~\f | c'~ | c'2 r2 | r2 r4 g-. | as-. c'-. r2 }
 \new Staff { \global \clef bass as,1~\f | as,~ | as,2 r2 | r2 r4 es-. | as-. as,-. r2 }
>> }
