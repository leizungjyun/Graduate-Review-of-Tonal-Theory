\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \key g \major \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \clef treble \global d''8([ c''] b'4) a'4.(\p b'16[ c'']) | d''8([ e'' c'' a']) g'4( \acciaccatura b'8 a'8[ g']) | g'2 g''4.(\fz fis''8 | fis''8[ e''] d''4) e''4.(\fz d''8 | d''8[ c''] b'4) a'4.(\p b'16[ c'']) | d''8([ e'' c'' a']) g'4( \acciaccatura b'8 a'8[ g']) | g'2 \bar "||"  }
 \new Staff { \clef treble \global fis'4( g') fis'4.(\p g'16[ a']) | g'4( e'8[ a']) g'4( fis') | g'2 <g g'>4.\fz g'8 | g'8.([ a'16]) b'4 c''4.(\fz b'8) | fis'4( g') fis'4.(\p g'16[ a']) | g'4( e'8[ a']) g'4( fis') | g'2 }
 \new Staff { \clef alto \global <d' a'>4-. <d' b'>-. d'2\p | g4( e'8[ c']) b4( \acciaccatura d'8 c'4) | b2 <g d'>\fz | e'8.([ fis'16]) g'4 g'4.\fz g'8 | <d' a'>4-. <d' b'>-. d'2\p | g4( e'8[ c']) b4( \acciaccatura d'8 c'4) | b2 }
 \new Staff { \clef bass \global d4 g c2\p | b,4( c d) d-. | g,2 b4.\fz b8 | c'4 g c4.\fz g8 | d4 g c2\p | b,4( c d) d-. | g,2 }
>> }
