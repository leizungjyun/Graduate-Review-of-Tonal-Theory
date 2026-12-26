\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 489\pt }
global = { \key d \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { \grace { fis'16([ d''] } a''4)\pp\( \grace { g'16_([ cis''] } e''4) \grace { d'16_([ a'] } d''4) \grace { a16_([ cis'] } a'4) |
\grace { g16_([ b] } b'4) \grace { e16_([ d'] } g'4) \grace { a16_([ d'] } a'4) \grace { a16_([ d' a'] } d''4) |
\grace { cis'16_([ g'] } e''4) \grace { g16_([ cis' e'] } a'4) \grace { a16_([ d' a'] } d''4) \grace { a'16_([ d'' a''] } d'''4)\) |
\clef bass << { c'!1 } \\ { fis2_\trill( \acciaccatura e8 fis16[ g a b] c'[ d' e' fis']) } >>\clef treble }
lower = \absolute { \grace { s8 } d,4.( a,8 fis4. a,8) | d,4.( a,8 fis4. a8) | d,4.( a,8 fis4. a,8) | d,4.( a,8 d4. a,8) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
