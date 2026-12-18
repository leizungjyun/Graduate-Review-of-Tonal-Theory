\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 562\pt }
global = { \key g \minor \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <a' c''!>4 <a' c''>8 <g' bes'>4 <g' bes'>8 | <fis' a'>4.~ <fis' a'>4 << { c''!8~ | c''8 c''([ b']) r d''([ c'']) | r es''([ d'']) r f''([ es'']) } \\ { s8 | <f'! as'>4. g' | g' g' } >> | r8 es''([ g']) r g'([ fis']) | <c' a'>4. <bes g'>4 s8 \bar "||" \key g \major }
lower = \absolute { << { r8 es'([ d']) r es'([ d']) } \\ { fis4. g } >> | d8 es'([ d'] cis'[ d']) r | << { d'4. es' } \\ { g2. } >> | <g b>4. <c c'> | <d bes des'>4. <d a c'> | << { g,8([ d fis] g4) r8 } \\ { g,4.~ g,4 s8 } >> \key g \major }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
