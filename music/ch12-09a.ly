\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 424\pt }
global = { \time 2/4 \key g \major  }
upper = \absolute { d''8([\p g'']) g''-.[ g''-.] | fis''([ e'' dis'') e''~]\< | e'' d''!4 c''8~ |
c''8[\! b'-. b'-. b'~] | b'[ a'-. a'-. a'~] | a'[ g'( e'' g')] |
fis'([\mf d'' g' cis'']) | <fis' d''>4 r \bar ":|."  }
lower = \absolute { \clef treble <g' b'>2 | <g' c''> | <fis' a'>4( <dis' fis'> | <e' g'>) r |
<c' e'>2 | <cis' e'> | d'4( <a e'> | d') r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
