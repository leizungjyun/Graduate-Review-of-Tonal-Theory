\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \time 6/8 }
upper = \absolute { g''4.(\p g''8-.[\< g''-. g''-.] | c'''4\> g''8 e''\!) r r |
 g''4( e''8 \acciaccatura d''8 c''[ b' c''] | d''4 b'8 g') r r | \break
 g''4.( g''8-.[\< g''-. g''-.] | c'''4\> g''8 e''\!) r r |
 g''4(\> e''8 \acciaccatura e''8 d''[ c'' d''] | c''4.\!) r8 r4 }
lower = \absolute { \clef treble c'8([ e' g']) c'([ e' g']) | \repeat unfold 4 { c'8[ e' g'] }
 g[ d' g'] g[ d' g'] | \repeat unfold 5 { c'8[ e' g'] } g[ d' g'] |
 \clef bass c[ e g] c'4. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
