\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 484\pt }
global = { \time 3/4  }
upper = \absolute { R2.*3 | \tuplet 3/2 { d'8([ e' d']) } r4 r \bar "||" b'8.( [^\markup \italic "espressivo" c''16] d''4 a') }
lower = \absolute { r4 <a b f'>4(^\pp_\markup \italic "sotto voce" <a c' f'> | <a d' f'> <a b f'> <a c' f'> | <a d' f'> <a b f'> <a c' f'>) | r <a c' f'>2~ | <a d' f'>4 <a d' f'>4 <a d' f'>4  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
