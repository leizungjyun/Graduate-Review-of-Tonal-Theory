\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 513\pt }
global = { \time 6/1 \omit Staff.TimeSignature \override NoteHead.style = #'baroque }
\score { <<
 \new StaffGroup <<
 \new Staff { \clef treble \global c''\breve. r1 r r | R1*6 | r1 r c'' d''\breve. | r1 r d'' e'' e'' e'' }
 \addlyrics { mor A -- mor A -- mor do -- ve }
 \new Staff { \clef "treble_8" \global r1 r r b b b | c' c' d' c' b\breve | a\breve r1 r r r | R1*6 }
 \addlyrics { il ciel mi -- ran -- do il piè fer -- mò }
 \new Staff { \clef "treble_8" \global r1 r r g^\markup { \tiny \musicglyph "accidentals.natural" } g g | a a a a\breve gis1 | a\breve r1 r r r | R1*6 }
 \addlyrics { il ciel mi -- ran -- do il piè fer -- mò }
 \new Staff { \clef bass \global r1 r r g g g | f e d e\breve e1 | a,\breve r1 r r r | R1*6 }
 \addlyrics { il ciel mi -- ran -- do il piè fer -- mò }
 >>
 \new PianoStaff <<
 \new Staff { \global << { c''\breve. b'\breve. | a'\breve. a'\breve gis'1 | a'\breve. b'\breve.~ | b'1 c''\< d'' <gis' e''>\breve.\! } \\ { e'\breve.~ e'\breve. | c'\breve d'\breve c'1 b | c'\breve. d'\breve. | s1*6 } >> }
 \new Staff { \clef bass \global \repeat unfold 2 { a\breve. g\breve. | f\breve. e\breve. | } }
 >>
>> }
