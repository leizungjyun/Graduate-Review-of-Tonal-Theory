\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 543\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { e''!16[ f'' d'' e''] c''[ d'' bes' c''] a'[ bes' c'' d''] e''[ f'' e'' f''] | \acciaccatura g''8 f''8[ e''!16 d''] \acciaccatura e''8 d''8[ c''16 bes'] a'4 << { g'8.[\trill f'32 g'] } \\ { e'!4 } >> | f'4 r r2 }
lower = \absolute { g8[ f e! c] f4 a, | bes,4 bes c' c | f16[ c' b! c'] d'[ c' b c'] bes![ c' a c'] g[ c' f c'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
