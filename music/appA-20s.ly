\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 560\pt }
global = { \time 6/8 \omit Staff.TimeSignature\key c \minor  }
upper = \absolute { d'''16([ c'''! b''!8 as''!] \grace { g''16_\([ as'' bes''!] } as''8\)[ g'' f'']) | f''([ d'' es'']) \stemDown g''16([ g' fis'' g' g'' g'] | b'![ g' c'' g' d'' g']) g''([ g' fis'' g' g'' g'] | c''[ g' d'' g' es'' g']) c'''([ c'' b''! c'' c''' c'']) }
lower = \absolute { \clef treble r8 d''([ c''] b'![ d'' g'] | c''4.) r \clef bass | f8([ es d]) r4. | es8([ d c]) r4. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
