\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 463\pt }
global = { \key d \minor \time 3/4 }
upper = \absolute { << { a'4 bes'8[ a' cis'' d''] | g'8[ a'] bes'2~ | bes'8[ a' g' e'' a' g'] |
fis'8[ g'] a'2~ | a'8[ d'' bes' a' g' fis'] | g'[ bes' a' g' f'! e'] } \\ { f'4 g' f' | e' e'2~ | e'4 <e' g'> e' | d' d'2~ | d'4 d' d' | cis' cis' cis' } >> }
lower = \absolute { << { d'4 d' d' | bes8[ a] g2~ | g8[ e] a4 a | a8[ g] fis2~ | fis4 g g | a e a8[ g] } \\ { d4 d d | d4. f8[ e d] | cis4 cis cis | c!4. es8[ d c] | bes,4 bes, bes, | a, a, a, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
