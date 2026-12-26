\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 490\pt }
global = { \key g \major \time 6/8 \partial 8 }
upper = \absolute { d''8 | b'16[ ais' b' d'' g' b'] a'![ gis' a' c'' fis' a'] | g'![ d' e' fis' g' a'] b'[ c'' d'' e'' fis'' g''] | \grace { \once \omit Stem \once \override NoteHead.font-size = #0 \once \override Parentheses.font-size = #3 \parenthesize d''4 } a''16[ g'' b'' g'' fis'' e''] dis''[ e'' g'' e'' d''! c''] }
lower = \absolute { r8 | <g d'>4. <g c'> | <g b>4 r8 r4 r8 | \clef treble <b g'>4. <c' g'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
