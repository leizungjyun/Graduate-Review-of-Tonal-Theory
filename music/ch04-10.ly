\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 460\pt }
global = { \key d \minor \time 3/8 \partial 8. }
upper = \absolute { \stemDown a'16\p([ f'' e''] \bar ".|:"
 d''8)-! r16 a'([ f'' e''] | d''8)-! r16 a'([ f'' e''] | d''8)-! r16 a'([ f'' d''] |
 e''8)-! r16 a'([ g'' f''] | e''8)-! r16 a'([ g'' f''] | e''8)-! r16 a'([ g'' f''] |
 e''8)-! r16 a'([ g'' e''] | f''8)-! }
lower = \absolute { r16 r8
 \repeat unfold 3 { << { d16[ s d' f'] s8 } \\ { \autoBeamOff d16 a8.~ a8 } >> | }
 \repeat unfold 4 { << { a,16[ s cis' e'] s8 } \\ { \autoBeamOff a,16 a8.~ a8 } >> | }
 << { d16 } \\ { d16 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
