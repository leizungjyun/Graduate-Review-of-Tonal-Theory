\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 573\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { g''4.^(\trill fis''\trill | g''\trill fis''\trill | g''2.)\fermata\trill \bar "||" g'4(\p c''8 \acciaccatura d''8 c''8[ b' c''] | e''4 d''8 c''4) r8 | g''8([ fis'' a''] g''[ e'' c'']) }
lower = \absolute { \mergeDifferentlyDottedOn g8([ b d']) g([ a d']) | g8([ b d']) g([ a d']) | <g b>2.\fermata \clef treble | << { c'8_([ e' e']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ f' f']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ e' e']) c'_( [ e' e']) } \\ { c'4. c' } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
