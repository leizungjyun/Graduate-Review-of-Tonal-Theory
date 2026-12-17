\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 448\pt }
global = { \time 2/4 \key g \major \omit Staff.TimeSignature }
upper = \absolute { \bar ".|:" r8 a''-.[\p a''-. a''-.] | b''([ a'' g'' fis'']) |
g''\mf d'-.[ d'-. d'-.] | e'([ d' c'! b]) | r8 e'''-.[\p e'''-. e'''-.] |
d'''([ c''' b'' a'']) | g''4 b''8([ a''] | g''4) r \bar ":|."  }
lower = \absolute { \clef treble << { r8 c''-.[ c''-. c''-.] | d''([ c'' b' a']) } \\ { d'2~ d' } >> |
<g' b'>8([ d'' <g' b'> d'']) | <g' b'>([ d'' <g' b'> d'']) |
c'([ a' e' a']) | c'([ a' e' a']) | d'([ b' <d' fis'> c''] | <g' b'>4) r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
