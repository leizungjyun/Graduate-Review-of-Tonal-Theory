\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 565\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { <c' f' a' c''>4. d''16([ c'']) bes'8-![ a'-! g'-! f'-!] | << { f'8([ d'']) d''4(~ d''8[ c'') e''!( f'']) } \\ { s4 f'4~ f'8 s4. } >> | f''8( g'4 a'8) f''8( g'4 a'8) | c''4 bes'!8.([\trill a'32 bes']) a'8-![ a'( bes' c'']) | \acciaccatura c''8 d''4.( c''!16[ bes']) a'8_([ g' a' bes']) }
lower = \absolute { <f, f>2 r | r4 <bes, bes>2( a4) | <b! d'>4( c') <b d'>( c') | d'4 e'! f' r | r8 bes,([ d g]) bes4 r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
