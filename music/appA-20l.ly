\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 560\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { << { g'4(\f c''8 \acciaccatura d''8 c''8[ b' c''] } \\ { e'4. e' } >> | << { e''4 d''8 c''4) r8 } \\ { f'4. e'4 s8 } >> | g''8([ fis'' a''] g''[ e'' c''] | e''4 d''8\trill c''4) r8 | b'16([ e' c'' e' c'' e'] c''[ e' d'' e' e'' e']) }
lower = \absolute { c8([ g c']) c([ g c']) | c8([ g b]) c([ g c']) | c([ e g]) c([ e g]) | c([ f g]) c([ e g]) | gis8([ a]) a-! a([ b c']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
