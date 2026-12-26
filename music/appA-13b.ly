\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 570\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { b'16[ c'' d'' cis'' e'' d''] a'4 ais'8 | b'16[ ais' b' g' a'! b'] c''![ b' c'' a' b' c''] | d''[ cis'' d'' b' c''! d''] e''[ fis'' g'' dis'' e'' c''] | b'[ c'' cis'' d'' b' g'] d'[ fis' a' c''! a' fis'] | a'8[ gis'16 a' b' a'] g'!4 d''16[ b'] }
lower = \absolute { \clef treble <d' g'>4. <d' fis'>4 r8 | \clef bass g8( d'4)\sf a8( d'4)\sf | b8( g'4)\sf c'8( g'4)\sf | d'8([ g']) r <d c'>4. | <g c'>4.^(_\( <g b>4)\) r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
