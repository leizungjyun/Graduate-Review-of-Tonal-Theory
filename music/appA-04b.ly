\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 526\pt }
global = { \key bes \major \time 3/4 \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble f''8([\< es''])\! g''4-.\> g''-.\! | g''-. r r | r f''16([ es''8.]) d''16([ c''8.]) | bes'!4-. r r | <f' c''>2.->\mf\trill | <d' bes'>4-. <f' c''>->\trill <d' bes'>-. | <f' c''>->\trill <d' bes'>-. <f' c''>->\trill | <d' bes'>-. r }
 \new Staff { \global \clef treble R2. | r4 g'-.\p g'-. | g'-. r r | r d'-. d'-. | r es'-.\mf es'-. | d'-. r r | R2. | r4 r }
 \new Staff { \global \clef alto R2. | r4 c'-.\p c'-. | c'-. r r | r bes-. bes-. | r a-.\mf a-. | bes-. r r | R2. | r4 r }
 \new Staff { \global \clef bass R2. | r4 es-.\p es-. | es-. r r | r f-. f-. | r f,-.\mf f,-. | bes,-. r r | R2. | r4 r \bar ":|." }
>> }
