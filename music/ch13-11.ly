\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 466\pt }
global = { \time 4/4 }
upper = \absolute { \clef bass << { c'1  } \\ { r4\p <e g>_(\< <f a> <e g>\!) } >> | <f a c'>4 \clef treble a8\>[ f] a[ c' f' a']\! | << { c''2. c''4( } \\ { r4_\markup { \column { \italic "più" \dynamic p } } <c' e' g'>4(\< <c' es' as'> <c' e'! g'>)\! } >> | << { <as' c''>4) c''8([ es'] as'[ c'' es'' as'']) } \\ { es'4\> r4 r8 \once \override NoteColumn.force-hshift = #0 c''4.\! } >> | << { c'''4 as''8([ f''] as''[ c''' f''' as''']) } \\ { c''2~ c''8[ c''( f'' as'']) } >> | \ottava #1 << { <c'' e'' g'' c'''>1~ | <c'' e'' g'' c'''>1\fermata } \\ { r2 <g' c'' e''!>4 r | <g' c'' e''>1_\fermata } >> \ottava #0 }
lower = \absolute { << { r4 c c c } \\ { s4 c,( f, c,) } >> | <f,, f, c>1 | r4 <c g>( <as, es as> <c e! g>) | <as, es c'>1 | <f, as c'> | <c g e'!>4 r <c, g, c> r | <c, g, c>1\fermata  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
