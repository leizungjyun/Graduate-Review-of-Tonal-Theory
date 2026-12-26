\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 198\pt }
global = { \omit Staff.TimeSignature \time 2/4 \key c \minor \partial 4 }
soft = \markup { \italic sempre \dynamic p }
celloLine = { \clef bass \global es4(^\markup\null _\soft | as, bes, | es, es) | }
\score { <<
 \new Staff { \global g'4(_\soft | as' f' | g' es') | }
 \new Staff { \celloLine }
 \new PianoStaff <<
  \new Staff { \global es'8( bes | c'[ f' d' as] | bes[ es' g bes]) | }
  \new Staff { \clef bass \global es4( | as, bes, | es, es) | }
 >>
>> }
