\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 540\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { << { f'8([ d'']) d''4(~ d''8[ c'') e''!( f''~]) } \\ { s4 f'4~ f'8 s4. } >> | f''8[ g'( a') f''~] f''[ g'( a') f''-.] | << { c''4( b'!8[ bes'!]) a'([ a' bes' c'']) } \\ { <d' f'>4( <e'! a'>) <f' a'> s } >> | \acciaccatura c''!8 d''4. e''!16[ fis''] g''[ a'' bes'' a''] g''[ a'' f''! g''] }
lower = \absolute { r4 <bes, bes>2( a4) | <b! d'>4( c') <b d'>( c') | s2. r4 | r8 d([ d']) c'-! bes-![ bes,-! bes( a)] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
