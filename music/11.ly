\version "2.24.4"
\include "common.ily"
\include "finale.ily"
\score {
 \new PianoStaff <<
  \new Staff \absolute {
   \global \set Score.currentBarNumber = #27 \partial 4. \opening \answer
   << { R2. } \\ { c''4. bes'4 aes'8 } >> | \break
   << { R2. | R2. | r4 r8 aes'4.^\p( | des''!4. bes' | es'' c'' | f''4. es''4 des''8) | c''4. }
   \\ { g'4. bes'~ | bes' aes'4 ges'8 | f'4.~ f'8( d' es') |
      f'( bes' aes'~ aes' f' g'!) | g'( c'' bes'~ bes' g' a') |
      aes'!( bes' aes' g' aes' bes') | es'4. } >>
  }
  \new Staff \absolute {
   \global \clef bass \partial 4. aes4.(^\p | des' bes | es' c' | f' es'4 des'8) |
   \leftReply aes8 g aes bes c' d' |
   es' f' d' es' f' des' | c' es' des' c' des' es'~ |
   es' c' des'~ des' b c'~ | c' bes des'! es'4 des'8 |
   c'4 c8 f4 es8 | des4 d8 es f g | aes8[ \once \omit NoteHead aes8] s8
  }
 >>
}
