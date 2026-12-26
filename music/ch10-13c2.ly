\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 282\pt }
global = { \key a \major \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \clef treble \global bis'8([ cis'') cis'' cis''] bis'([ cis'') cis'' cis''] | d''4 d' r8 d''[ d'' d''] | cis''2 \once \override TrillSpanner.bound-details.left.padding = #0.8 \afterGrace b'2\startTrillSpan { a'16[ b'] } | a'4\stopTrillSpan }
 \new Staff { \clef treble \global a2( a')~ | a' b' | e'4 a'2 gis'4 | a' }
 \new Staff { \clef alto \global fis1^~ | fis2 gis | a4 fis'2 e'8([ d']) | cis'4 }
 \new Staff { \clef bass \global fis1^~ | fis2 gis | a4 fis d e | a, }
>> }
