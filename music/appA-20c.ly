\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 560\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { << { e''4 d''8 c''4 r8 } \\ { f'4. e'4 s8 } >> | g''8([ fis'' a''] g''[ e'' c''] | e''4 d''8\trill c''4) r8 | b'16([ e' c'' e' c'' e'] c''[ e' d'' e' e'' e']) | e''([ a' f'' a' f'' a'] f''[ a' g'' a' a'' a']) }
lower = \absolute { c8([ g b]) c([ g c']) | c([ e g]) c([ e g]) | c([ f g]) c([ e g]) | gis8([ a]) a-! a([ b c']) | <cis cis'>([ <d d'>]) <d d'>-! <d d'>([ <e e'> <f f'>]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
