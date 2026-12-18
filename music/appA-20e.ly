\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 585\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { g'4(\p c''8 \acciaccatura d''8 c''8[ b' c''] | e''4 d''8 c''4) r8 | g''8([ fis'' a''] g''[ e'' c''] | e''4 d''8\trill c''4) r8 \bar "||" e'''16([\f d''' c''' b'' a'' g''] fis''[ g'' a'' c''' d''' e'''] | d'''[ c''' b'' a'' g''! fis''] g''[ fis'' g'' b'' c''' d''']) }
lower = \absolute { \mergeDifferentlyDottedOn \clef treble << { c'8_([ e' e']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ f' f']) c'_( [ e' e']) } \\ { c'4. c' } >> | << { c'8_([ e' e']) c'_( [ e' e']) } \\ { c'4. c' } >> | <g f'>4.( <c' e'>4) r8 | <c'' e''>4-! r8 <c'' e''>4-! r8 | <b' d''>4-! r8 <b' d''>4-! r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
