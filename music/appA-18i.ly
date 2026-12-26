\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 579\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { \acciaccatura e'8 e''4-.-- dis''16(->[ b'8]) r16 d''!16(->[ b'8]) r16 | \tuplet 3/2 { d''8[ e'' d''] } c''8-.[ r16 <e'' a''>16(] a'4)-> | << { \tuplet 3/2 { bes'8([^\markup \italic "poco riten." e'' d'']) } <gis' b'!>4-._( <gis' b'>-.) } \\ { \tuplet 3/2 { bes'4\> a'8 } s4 s4\! } >> | << { \tuplet 3/2 { bes'8([ e'' d'']) } <gis' b'!>2~ } \\ { \tuplet 3/2 { bes'4\> a'8\! } s2 } >> | << { b'8.[^\markup \italic "a tempo" c''16] d''4. a'8 } \\ { gis'2( g'8)[ a'] } >> }
lower = \absolute { \grace s8 <b, gis>4( e,) e, | <c a>4( e,) e, | \clef treble \tuplet 3/2 { g'8([ fis' f'!]) } e'4-._( e'-.) | \tuplet 3/2 { g'!8([ fis' f'!]) } e'2 | \clef bass <a d' f'>4 <a d' f'>4 <a d' f'>4  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
