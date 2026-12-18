\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 560\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { b'16([ c'' d'' c'' b' a'] g'4) r8 | << { g'4(\f c''8 \acciaccatura d''8 c''8[ b' c''] } \\ { e'4. e' } >> | << { e''4 d''8 c''4) r8 } \\ { f'4. e'4 s8 } >> | g''8([ fis'' a''] g''[ e'' c''] | e''4 d''8\trill c''4) r8 }
lower = \absolute { \clef treble g'4 r8 \clef bass g16([ a g f! e d]) | c8([ g c']) c([ g c']) | c8([ g b]) c([ g c']) | c([ e g]) c([ e g]) | c([ f g]) c([ e g]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
