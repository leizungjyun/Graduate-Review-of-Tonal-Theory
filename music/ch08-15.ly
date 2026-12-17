\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 189\pt }
global = { \omit Staff.TimeSignature \cadenzaOn\key es \major }
upper = \absolute { << { \slurDown bes'4( \bar "|" \omit Stem d'') \bar "|" \undo \omit Stem \slurUp as'4( s4 as'4) \bar "|" g'4 } \\ { g'4 f' f' es' \omit Stem d' \undo \omit Stem es' } >> \bar "||"  }
lower = \absolute { es4 bes, f s bes es }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
