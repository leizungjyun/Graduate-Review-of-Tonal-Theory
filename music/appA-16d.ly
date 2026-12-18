\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 520\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <d' g' b'>4 r8 r4 <d'' d'''>8 | <gis' gis''>4 <gis' gis''>8 <e'' e'''>4 <e'' e'''>8 | <a' a''>4. <bes' bes''> | <b'! b''!>4. <c'' c'''>4 <a' a''>8 }
lower = \absolute { g,16[ d g d g, d] b,[ d g d b, d] | b,[ d gis d b, d] b,[ d gis d b, d] | c[ e a e c e] cis[ g bes g cis g] | d[ g b! g d g] d[ fis c'! fis d fis] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
