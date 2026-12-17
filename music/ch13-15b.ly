\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 430\pt }
global = { \time 2/4 \omit Staff.TimeSignature \key e \major  }
upper = \absolute { <b e' gis'>8 r \acciaccatura fis''8 e''16([_\markup \italic "cresc." dis'' e'' fis''] |
\acciaccatura a''8 gis''16[ fis'' gis'' a''] <b' b''>8[\> <a' a''>] |
<gis' gis''>8[\!_\markup \italic "cresc." <fis' fis''>)] <fis' fis''>8-.( [ <gis' gis''>-.) ] |
<a' a''>8([ <cis'' cis'''> <b' b''>)] <dis'' a'' dis'''>-!\f |
<e'' gis'' e'''>4-! r8 <e' gis'>8\p }
lower = \absolute { e,8 \clef treble e'16[ b] e'[ b e' b] |
e'[ b e' b] gis'[ b fis' b] | e'[ b dis' b] dis'[ b eis' b] |
fis'[ b a' b] gis'[ b fis' b] | \clef bass e'[ b gis b] e[ b b, b] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
