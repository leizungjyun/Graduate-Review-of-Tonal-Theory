\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 401\pt }
global = { \key a \major \omit Staff.TimeSignature \time 6/8 }
\score { \new StaffGroup \with { \remove Span_bar_engraver } <<
 \new Staff { \global \autoBeamOff e'8. fis'16 e'8 cis''4 cis''8 | \slashedGrace b'8 a'4 a'8 r4 a'8 | b'8. cis''16 b'8 e''8. fis''16 e''8 | cis''4 r8 }
 \addlyrics { träum -- te von bun -- ten Blu -- men, so wie sie wohl blü -- hen im "Mai;" }
 \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
  \new Staff { \global cis'8(\p e' a') cis'( e' a') | cis'( fis' a') cis'( fis' a') | d'( fis' b') d'( e' gis') | cis'( e' a') }
  \new Staff { \clef bass \global a8 r r a r r | fis r r fis r r | d r r e r r | a, r r }
 >>
>> }
