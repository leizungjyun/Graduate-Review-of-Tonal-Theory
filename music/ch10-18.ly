\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 445\pt }
\score { \new Staff { \omit Staff.TimeSignature \cadenzaOn << { <e'' g''>4 <dis'' fis''> \bar ":|."
<b' d''> <a' c''> <a' c''> <g' b'> \bar "|"
<g' b'> <fis'! a'> a' fis'! \bar "|"
<b' e''> d'' <g' a' c''> \bar "|" <a' c''> <g' b'> \bar "|" b' } \\ { <e' b'>4 <fis' b'> <e' g'> <e' g'> <d' fis'!> <d' fis'>
<c' e'> <c' e'> <b dis' fis'> <a b dis'> <g e'> s a
<d' fis'!> <g fis'> <c' e' g'> } >> \bar "||"  } }
