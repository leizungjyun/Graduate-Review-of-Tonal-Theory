\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 450\pt }
global = { \key d \major \time 6/8 \omit Staff.TimeSignature \set Score.currentBarNumber = #4 }
upper = \absolute { fis''4.( e''8) r b | e'[ b e'] g'[ e' g'] | b'4 b'8 b'4 dis''8_\markup { "(" \dynamic mf ")" } | fis''16([ e'' g'' fis'' a'' g''] b''8) r cis'' | e''4.( d''!8) r }
lower = \absolute { \clef treble <a d'>4.^( _\( <a cis'>8)\) r \clef bass b, | e[ b, e] g[ e g] | b4 b8 b4 \clef treble <fis' a'>8 | <g' b'>4 r8 r r <a e'> | <d' g'>4.^( _\( <d' fis'>8)\) r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
