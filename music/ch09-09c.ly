\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 446\pt }
global = { \key bes \major \time 6/8 \omit Staff.TimeSignature }
\score { <<
\new Staff { \global c''4 c''8 es''8.[ c''16 a'8] | bes'4.( d''4.) | bes'8([ f') d'] f'8.[ es'16 c'8] | bes4.~ bes4 r8 \bar "|."  }
\addlyrics { Sleep in heav -- en -- ly "peace," __ Sleep __ in heav -- en -- ly "peace." __ }
\addlyrics { Christ the Sav -- iour is "born!" __ Christ __ the Sav -- iour is "born!" __ }
\new PianoStaff <<
 \new Staff { \global <f' c''>4 q8 << { es''8.[ c''16 a'8] } \\ { a'4 <f' a'>8 } >> | <f' bes'>4. <bes' d''> | << { bes'8[ f' d'] } \\ { d'4 bes8 } >> <a f'>8.[ <c' es'>16 <a c'>8] | bes4.~ bes4 r8 }
 \new Staff { \clef bass \global <f a>4 q8 <f c'>4 <f f'>8 | <bes d'>4. <bes f'> | f4 f8 <f, f>4 q8 | <bes, d>4.~ q4 r8 }
>>
>> }
