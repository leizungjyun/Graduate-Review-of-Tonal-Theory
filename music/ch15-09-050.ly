\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 558\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { f'8-![ f'16( a'] g'[ bes' a' c'']) bes'8-![ f'16( a'] g'[ bes' a' c'']) | bes'8[ f'16( a'] g'[ bes' a' c'']) bes'16([ d'' c'' es''!] d''[ f'' e''! g'']) | f''16[ g'' a'' g''] f''[ es''! d'' cis''] d''[ c''! bes' a'] g'[ f' e'! d'] }
lower = \absolute { << { a8 r e'!8([ es'!]) d' r e'!8([ es'!]) } \\ { f8 s8 r4 f8 s8 r4 } >> | << { d'8 r e'!8([ es'!]) } \\ { f8 s r4 } >> d'8[ a bes g] | a4 r bes r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
