\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 504\pt }
global = { \partial 4 }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.85 } }
\score { <<
 \new Staff { \global \autoBeamOff r4 | c''4.^\f g'8 e'8. c'16 e'8. g'16 | c''4 r4 r2 | c''4. e'8 g'8. g'16 g'8 g' | c'4 r4 r2 }
 \addlyrics { Got -- tes ist der O -- ri -- ent! Got -- tes ist der Oc -- ci -- dent! }
 \addlyrics { \override LyricText.font-shape = #'italic The O -- ri -- ent is \skip 1 "God’s!" The Oc -- ci -- dent is \skip 1 "God’s!" }
 \new PianoStaff <<
 \new Staff { \global <g' d'' g''>8\f r | <e' c'' e''>1-> |
r4 <g' d'' g''>8\f r <e' c'' e''>\f r <c' a' c''>\f r |
<c' e' g'>2-> <b d' g'>-> | c'8 r <g' d'' g''>\f r <e' c'' e''>\f r <c' g' c''>\f r }
 \new Staff { \clef bass \global <b,, b,>8 r | <c, c>1-> | r4 <b,, b,>8 r <c, c> r <f, f> r | <g, g>2-> <g,, g,>-> | <c, c>8 r <b,, b,> r <c, c> r <e, e> r }
 >>
>> }
