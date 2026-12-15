\version "2.24.4"
\include "common.ily"
tune = \absolute {
  \startSong \autoBeamOff
  f'4^\mf f' g' | e'4. f'8 g'4 | a' a' bes' | a'4. g'8 f'4 | \break
  g' f' e' | f'2. | c''4^\markup { \translate #'(5 . 1) "sequence" }\startGroup c'' c'' | c''4. bes'8 a'4\stopGroup |
  bes'4\startGroup bes' bes' | \break
  bes'4. a'8 g'4\stopGroup | a'4 bes'8( [a']) g'([ f']) | a'4. bes'8 c''4 |
  d''8(^\markup\italic "broader" [bes']) a'4( g'8.) f'16 | f'2. \bar "|."
}
wordsA = \lyricmode {
  \set stanza = "1." God save our gra -- cious "King," Long live our no -- ble "King,"
  God save the "King!" Send him vic -- to -- ri -- "ous," Hap -- py and
  glo -- ri -- "ous," Long to __ reign __ o -- ver "us," God __ save __ the "King!"
}
wordsB = \lyricmode {
  \set stanza = "2." O Lord and God a -- "rise," Scat -- ter his en -- e -- "mies,"
  And make them "fall." Con -- found their pol -- i -- "tics," Frus -- trate their
  knav -- ish "tricks," On Thee __ our __ hopes we "fix," God __ save __ the "King!"
}
wordsC = \lyricmode {
  \set stanza = "3." Thy choic -- est gifts in store On him be pleased to "pour,"
  Long may he "reign!" May he de -- fend our laws And ev -- er
  give us cause To sing __ with __ heart and "voice," God __ save __ the "King!"
}
support = \absolute {
  \startSong \clef bass
  f2. | c2. | f2. | f4 c f | bes,4 c2 | f2. | f2.~ | f2. |
  c2.~ | c2. | f2. | f2. | bes,4 c2 | f2.
}
\score {
  \new PianoStaff \with { \remove Span_bar_engraver } <<
    \new Staff << \new Voice = "song" \with {
      \consists Horizontal_bracket_engraver
      \override HorizontalBracket.direction = #UP
    } { \tune } >>
    \new Lyrics \lyricsto "song" { \wordsA }
    \new Lyrics \lyricsto "song" { \wordsB }
    \new Lyrics \lyricsto "song" { \wordsC }
    \new Staff { \support }
    \new Lyrics \lyricmode {
      I2. V2. I2. I4 V I \markup { ii \super 6 }4 V2 I2. I2. \skip 2.
      \markup { V \super 7 }2. \skip 2. I2. \skip 2. IV4 V2 I2.
    }
  >>
}
