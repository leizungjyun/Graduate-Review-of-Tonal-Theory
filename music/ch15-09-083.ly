\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 564\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { fis''16[ cis'' d'' cis''] d''[ cis'' d'' cis''] d''[ es'' c''! d''] bes'[ c'' a' bes'] | g'16[ a' f' g'] es'[ f' d' es'] cis'8([ g' bes' cis']) | d'8^![ d''] r d'' r d'' r d'' | r8 d''([ cis'' d'']) cis''([ d'' cis'' d'']) }
lower = \absolute { <d d'>4 r r << { c'!4^( } \\ { d4 } >> | << { bes4) } \\ { es4 } >> r r << { g4^( } \\ { es4_( } >> | << { fis8) } \\ { d8) } >> r << { <g bes>8 r <fis a> r <g bes> r } \\ { d8 s d s d s } >> | <d fis a>4 r r2 \clef treble  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
