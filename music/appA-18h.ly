\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 546\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { <e' a'>2 e'4(-> | e''8-!) r dis''([ b' d''! b']) | \tuplet 3/2 { d''8([ e'' d'']) } c''8-.[ r16 a''16(] a'4)-> | \tuplet 3/2 { e''8[ f'' e''] } dis''8[ r16 b'16( d''!8 b']) | \tuplet 3/2 { d''8([ e'' d'']) } cis''8-.[ r16 c''!16(] dis'4)-> }
lower = \absolute { a,4( <e c'>) r | <b, gis>4( e,) e, | <c a>4( e,) e, | <b, gis>4( e,) e, | <a, fis>4( e,) e, }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
