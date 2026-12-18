\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 551\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <b' d''>4-! <c'' es''>8( <b' d''>4)-! <c'' es''>8( | <b' d''>4)-! g''8( <c'' es''>4) <b' d''>8\fermata \bar "||" g'4(\p c''8 \acciaccatura d''8 c''8[ b' c''] | e''4 d''8 c''4) r8 | g''8([ fis'' a''] g''[ e'' c''] | e''4 d''8\trill c''4) r8 }
lower = \absolute { \mergeDifferentlyDottedOn r8 g'-. r r fis'-. r | r g'-. r r4.\fermata \clef treble | << { c'8_([ e' e']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ f' f']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ e' e']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ f' f']) c'_( [ e' e']) } \\ { c'4. c' } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
