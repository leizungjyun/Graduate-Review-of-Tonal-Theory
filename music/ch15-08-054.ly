\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { <fis' fis''>4 r16 d''([ cis'' d'']) | <bes' g''>8 r r16 d''([ cis'' d'']) | a'8 r r16 d''([ cis'' d'']) | <bes' g''>8 r r16 d''([ cis'' d'']) | a'4( b'!) }
lower = \absolute { d16[ d' fis d'] a[ d' fis d'] | d16[ d' g d'] bes[ d' g d'] | d16[ d' fis d'] a[ d' fis d'] | d16[ d' g d'] bes[ d' g d'] | d16([ d' fis d'] d[ d' gis d']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
