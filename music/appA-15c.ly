\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 567\pt }
global = { \key g \minor \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { f''4 es''8 r r c''( | bes'[ a' g'] fis'[ es'' d'']) | c''4( bes'8) r r << { d''8 } \\ { g'8 } >> | << { d''4 cis''8 g''4 cis''8 } \\ { g'4\< g'8 g'4 g'8\! } >> | << { cis''4.\fermata\fp \grace { d''32[ cis'' b'! cis''] } e''!8.[ d''16] d''4\fermata d''8 } \\ { g'4. s4 fis'4 s8 } >> }
lower = \absolute { c8([ es g] c'[ d' es'] | es'4) r8 r r fis,( | g,[ bes, d] g[ a bes]) | <es bes>4 <es bes>8 <es bes>4 <es bes>8 | \cadenzaOn <d bes>4.\fermata s4 <d a>4\fermata r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
