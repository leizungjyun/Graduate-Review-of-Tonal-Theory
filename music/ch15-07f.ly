\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 511\pt }
global = { \key f \major \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { << { r8 g'([ e' c' f' d']) } \\ { s4. b!4 s8 } >> | c'4 r \bar ":|.:" c' | e'8([ d' e' c' d' e'] | f'8[ e' f' d' e' f'] | g'8[ fis' g' e' f'! g']) | a'8[ f' a' c'' f'' a''] | <c'' c'''>2.( | <b'! b''!>2.) }
lower = \absolute { << { g,2. } \\ { s4. g,,4 s8 } >> | c,4 c r | << { c'2. | b! | bes! | a4 r r } \\ { c2.~ | c~ | c~ | c4 s2 } >> | \clef treble e'8([ d' e' c' d' e'] | f'8[ e' f' d' e' f']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
