\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 533\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { r8 f''([ e''! f'']) r es''!([ d'' es'']) | r8 d''([ d''']) d'''-! r d'''([ d'']) d''-! | r8 c''([ c''']) c'''-! r c'''([ c'']) c''-! | cis''8([ d'' e''! f'']) << { f'4( a'8[ g']) } \\ { s4 e'! } >> }
lower = \absolute { \clef treble <f' a'>2 <f' a'> \clef bass  | << { <a d'>2 <g bes> } \\ { fis2 g } >> | << { <g bes>2 <f a> } \\ { e!2 f! } >> | r4 << { g4 a( bes!) } \\ { b,!4 c2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
