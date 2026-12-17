\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 443\pt }
global = { \key d \major \time 2/2 \omit Staff.TimeSignature }
upper = \absolute { fis''4( e'') a'-.\f a'-. | d''2 fis''8([ e'' d'' cis'']) |
b'([ d'']) b'([ d'']) b''([ a'' gis'' fis'']) |
e''([ a'' fis'' d'']) cis''([ e'' d'' <d' b'>]) | <d' b'>4( <cis' a'>) \bar ":|."  }
lower = \absolute { \clef treble << { d'4( cis') } \\ { a2 } >> r2 \clef bass |
fis8([ d' a d']) d([ b fis b]) | e([ b gis b]) gis([ d' b d']) |
<a cis'>4 <d b> <e a> <e gis> | <a, e a>2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
