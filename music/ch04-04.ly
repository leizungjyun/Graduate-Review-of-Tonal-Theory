\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 252\pt }
global = { \omit Staff.TimeSignature \time 8/4 }
upper = \absolute { \once \override MultiMeasureRest.staff-position = #2 \once \override MultiMeasureRest.stencil = #(lambda (grob) (grob-interpret-markup grob (markup #:musicglyph "rests.0"))) R1*2 \bar "||" \once \override MultiMeasureRest.staff-position = #2 \once \override MultiMeasureRest.stencil = #(lambda (grob) (grob-interpret-markup grob (markup #:musicglyph "rests.0"))) R1*2 \bar "||" <g d''>1 <d' c''> \bar "||" <c' g''> <a' g''> \bar "||" }
lower = \absolute { <d, c'>1 <e, g> \bar "||" <c g'> <a f'> \bar "||" \once \override MultiMeasureRest.staff-position = #2 \once \override MultiMeasureRest.stencil = #(lambda (grob) (grob-interpret-markup grob (markup #:musicglyph "rests.0"))) R1*2 \bar "||" \once \override MultiMeasureRest.staff-position = #2 \once \override MultiMeasureRest.stencil = #(lambda (grob) (grob-interpret-markup grob (markup #:musicglyph "rests.0"))) R1*2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
