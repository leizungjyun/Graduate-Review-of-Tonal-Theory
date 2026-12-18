\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 587\pt }
global = { \time 6/8 \omit Staff.TimeSignature\key c \minor  }
upper = \absolute { e''!16([ c'' f'' c'' g'' c'']) c'''([ c'' b''! c'' c''' c''] | f''[ c'' g'' c'' as'' c'']) d'''([ d'' cis''' d'' d''' d''] | fis''[ d'' g'' d'' a''! d'']) d'''([ d'' cis''' d'' d''' d''] | g''[ d'' a''! d'' b''! d''] c'''[ d'' a'' d'' d''' d'']) \bar "||" \key c \major }
lower = \absolute { bes8([ as g]) r4. | as8([ g f]) r4. | c'8([ b! a!]) r4. | b!8([ a! g] fis[ a d]) \key c \major }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
