\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 581\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { a''16([ d''' cis''' d''' a'' d'''] b''[ d''' a'' d''' b'' d'''] | c'''![ d''' b'' c''' a'' b''] g''[ a'' fis'' g'' e'' fis''] | d''[ e'' c'' d'' b' c''] a'[ b' g' a' fis' g'] | e'[ fis' d' e' c' d']) s4. }
lower = \absolute { \clef treble fis'4-! fis'8-! g'4-! gis'8( | a'4) r8 r4. | R2. | r4. \clef bass b16[ c' a b g a] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
