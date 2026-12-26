\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 437\pt }
global = { \time 6/8 \key e \minor  }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble <e' b' e''>4-.\f r8 <b' b''>4-. r8 \bar ".|:" R2. | e'8\(\pp[ b g'] b'4.~ | b'16[ c''( a' fis' dis' b] e'4-.)\) r8 | R2. |
f'!8\(\pp[ c' a'] c''4.~ | c''16[ d''( b' g' e' c'] f'!4-.)\) r8 | R2. }
 \new Staff { \global \clef treble <g' b' e''>4-.\f r8 <b' fis''>4-. r8 \bar ".|:" R2. | r4. b4.(\pp | a4. g4-.) r8 | R2. | r4. c'4.(\pp | bes4. a4-.) r8 | R2. }
 \new Staff { \global \clef alto <b e'>4-.\f r8 <b fis'>4-. r8 \bar ".|:" R2. | R2. | fis4.(\pp e4-.) r8 | R2. | f!8(\pp[ c a] c'4. | g4. f!4-.) r8 | R2. }
 \new Staff { \global \clef bass e4-.\f r8 dis4-. r8 \bar ".|:" R2. | e8(\pp[ b, g] b4.~ | b4) b,8( e,4-.) r8 | R2. | f,!8(\pp[ c, a,] c4.~ | c4) c8( f,!4-.) r8 | R2. }
>> }
