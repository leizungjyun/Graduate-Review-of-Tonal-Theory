\version "2.24.4"
\include "common.ily"
tune = \absolute {
  \startSong \autoBeamOff \partial 4 f'8.^\mf f'16 |
  f'4 c' a'8. a'16 | a'4 f' f'8. a'16 | c''4. c''8 bes' a' | \break
  g'2 g'8. a'16 | bes'4 bes' a'8. g'16 | a'4 f' f'8. a'16 |
  g'4 c' e'8. g'16 | f'2. \bar "||"
}
wordsA = \lyricmode {
  \set stanza = "1." In a cav -- "ern," in a can -- "yon," Ex -- ca -- vat -- ing for a
  mine dwelt a mi -- "ner," for -- ty ni -- ner and his daugh -- ter Cle -- men -- "tine."
}
wordsB = \lyricmode {
  \set stanza = "2." Light she was and like a fair -- "y," And her shoes were num -- ber
  "nine," Her -- ring box -- es with -- out top -- ses san -- "dal’s" were for Cle -- men -- "tine."
}
support = \absolute {
  \clef bass \startSong \partial 4 r4 | f2.~ | f2.~ | f2. |
  c2.~ | c2. | f2. | c2. | f2.
}
analysisText = \lyricmode { \skip 4 I2. __ _2. _2. V2. \markup { V \super 7 }2. I2. V2. I2. }
\score {
  \new PianoStaff \with { \remove Span_bar_engraver } <<
    \new Staff << \new Voice = "song" { \tune } >>
    \new Lyrics \lyricsto "song" { \wordsA }
    \new Lyrics \lyricsto "song" { \wordsB }
    \new Staff { \support }
    \new Lyrics { \analysisText }
  >>
}
