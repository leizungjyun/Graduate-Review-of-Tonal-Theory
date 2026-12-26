\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 449\pt }
global = { \key f \major \time 6/8 \omit Staff.TimeSignature \partial 8 \bar ".|:" }
\score { \new StaffGroup <<
 \new Staff { \global c''8 | c''([ a']) f' c'([ f']) a' | c''([ bes']) a' g'4 c''8 | c''([ a']) f' d''([ bes']) g' | g'4 bes'16([ a']) g'4 }
 \addlyrics { Am Bach viel klei -- ne Blu -- men stehn, aus hel -- "len," blau -- en Au -- gen "sehn;" }
 \addlyrics { \override LyricText.font-shape = #'italic \override LyricText.font-size = #-1 "(Beside" the brook \skip 1 many flowers \skip 1 "grow," \skip 1 gazing \skip 1 \skip 1 with clear blue "eyes)" }
 \new PianoStaff <<
 \new Staff { \clef bass \global r8 | a8([\pp f c] a,[ c f]) | bes([ e c] bes,[ c e]) |
 << { f8[ a c'] f[ g d'] | g4 bes16([ a]) g4 } \\ { c4. d | e8[ c f] e4 } >> }
 \new Staff { \clef bass \global r8 | <f,, f,>2. | <g,, g,>2. | <a,, a,>4. <bes,, bes,>4 \once \override Parentheses.font-size = #6 \parenthesize <b,,! b,!>8 | <c, c>4 f,8 <c, c>4 }
 >>
>> }
