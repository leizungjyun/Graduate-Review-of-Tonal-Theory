\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 569\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { c'16[ f' a' c''] f''8 <f' a'>-! <a' c''>[ <g' bes'> <f' a'>-. <e'! g'>-.] | f'8[ f''16( a''] g''[ bes'' a'' c''']) bes''8-![ f''16( a''] g''[ bes'' a'' c''']) | bes''8-![ f''16( a''] g''[ bes'' a'' c''']) bes''16[ f'' c''' f''] d'''[ f'' e'''! f''] }
lower = \absolute { c8([ f a f]) c([ g bes g]) | << { a8 f'8([ e'! es'!]) d' f'8([ e'! es'!]) } \\ { f8 r r4 f8 r r4 } >> | << { d'8 f'8([ e'! es'!]) } \\ { f8 s4. } >> d'8[ a bes g] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
