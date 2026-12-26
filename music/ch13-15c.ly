\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \time 2/4 \omit Staff.TimeSignature \key e \major  }
upper = \absolute { << { a'8([ cis'' b')] dis''-! | e''4 s8 \stemDown g''! } \\ { dis'4 e'8\noBeam a' | gis'8( g'!4) s8 } >> |
a''8[_\markup \italic "cresc." c'''! b''] <dis'' a'' dis'''>-!\f |
\key e \minor <e'' g'' e'''>4-! r8 g'\p |
a'8([_\markup \italic "cresc. poco a poco" c'' b']) <a' dis''>-! }
lower = \absolute { fis16[ b a b] gis[ b fis b] | e[ b e' b] e'[ b e' b] |
\clef treble fis'[ b a' b] g'![ b fis' b] | \clef bass \key e \minor
e'[ b g b] e[ b b, b] | fis[ b a b] g[ b fis b] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
