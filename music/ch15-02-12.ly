\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \time 3/4 \key e \minor \omit Staff.TimeSignature }
upper = \absolute { << { d''2 a'8([ b'] | c''4\< b'8[ a']) g'([ a'] | b'4\! a'8[ g']) fis'([ g'] | fis'4.\<) b'8->(~\! b'[\> ais'] | fis'4)~ fis'8\!\noBeam b''->~\pp b''[ ais''] } \\ { <e' g'>2. | <dis' fis'>2. | <cis' e'>2. | <b dis'>2 <c'! e'>4 | <b dis'>4~ <b dis'>8 r <c''! e''>4 } >> }
lower = \absolute { b8([ c'] d'4 c'8[ b]) | a8([ b] c'4 b8[ a]) | g8([ a] b4 a8[ g] | fis8[ g] a4) g->( | <b, fis>4)~ <b, fis>8 r g'4-> }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
