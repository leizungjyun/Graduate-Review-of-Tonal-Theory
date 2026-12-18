\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 528\pt }
global = { \time 6/8  }
upper = \absolute { g'4(\p c''8 \acciaccatura d''8 c''8[ b' c''] | e''4 d''8 c''4) r8 | g''8([ fis'' a''] g''[ e'' c''] | e''4 d''8\trill c''4) r8 | b''16([ c'' c''' c'' c''' c''] c'''[ c'' b'' c'' a'' c'']) }
lower = \absolute { \mergeDifferentlyDottedOn \clef treble << { c'8_([ e' e']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ f' f']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ e' e']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ f' f']) c'_( [ e' e']) } \\ { c'4. c' } >> | gis'8([ a' a']) a'([ g'! f']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
