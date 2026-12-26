\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 404\pt }
global = { \key bes \major \omit Staff.TimeSignature\time 3/4 }
upper = \absolute { <bes' e''>4( <a' f''>8) r \acciaccatura f''8 es''16([ d'' es'' f'']) | g''4(_\markup \italic "cresc." c'') \acciaccatura d''8 c''16([ b' c'' d'']) | es''4( a') \acciaccatura bes'!8 a'16([ g' a' bes']) | \acciaccatura d''8 c''16([ b' c'' d'']) \acciaccatura f''8 es''16([ d'' es'' f'']) g''!8-![ r16 a'16] | c''4(\p bes'8) r \bar ":|." }
lower = \absolute { << { s4 f'8 } \\ { f4. } >> r8 r4 | << { r8 f[ a c'] es'4~ | es'8[ f c' es'] ges'4~ | ges' f' es' | es'4( d'8) r } \\ { s8 f4.~ f4~ | f8 f4.~ f4~ | f f f | bes4~ bes8 s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
