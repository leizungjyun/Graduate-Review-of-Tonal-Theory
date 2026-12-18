\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 447\pt }
global = { \key bes \major \omit Staff.TimeSignature \cadenzaOn \override NoteHead.duration-log = #2 \omit Dots }
upper = \absolute { \omit Stem g''4( f'') ( es'' d'' \bar "|" c'' \undo \omit Stem \stemDown bes') \bar "|" \omit Stem es''( d'' c'' \bar "|" bes' \undo \omit Stem \stemDown a') \bar "|" \stemDown <bes' d''>2 \bar "|" \omit Stem c''2 \bar "|" bes'2 \bar "|" f'''4 es''' d''' c''' s4 \bar "|" bes''2 \bar "||"  }
lower = \absolute { s1 \bar "|" s4 bes4 \bar "|" c'2. \bar "|" s4 f4 \bar "|" bes2 \bar "|" es'2 \bar "|" d'2 \bar "|" a4( s bes) es f \bar "|" \stemUp bes,2 \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
