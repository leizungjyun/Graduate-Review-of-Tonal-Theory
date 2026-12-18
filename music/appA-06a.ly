\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 408\pt }
global = { \time 6/1 \override Staff.TimeSignature.stencil = #ly:text-interface::print \override Staff.TimeSignature.text = \markup { \draw-circle #1 #0.13 ##f \bold "3" }  \override NoteHead.style = #'baroque }
\score { <<
 \new StaffGroup <<
 \new Staff { \clef treble \global R1*6 | R1*6 | r1 r a'1^\p b'\breve r1 | r1 r r r r b' }
 \addlyrics { A -- mor "A -" }
 \new Staff { \clef "treble_8" \global R1*6 | R1*6 | r1 r r r r g1^\pp | a\breve. b\breve. }
 \addlyrics { Di -- ce -- a }
 \new Staff { \clef "treble_8" \global R1*6 | R1*6 | r1 r r r r b1^\pp | a\breve. gis\breve. }
 \addlyrics { Di -- ce -- a }
 \new Staff { \clef bass \global R1*6 | R1*6 | r1 r r r r g1^\pp | f\breve. e\breve. }
 \addlyrics { Di -- ce -- a }
 >>
 \new PianoStaff <<
 \new Staff { \global <e'~ c''>\breve.\pp ^\markup \bold "(Lento, in due)" <e' b'>\breve. | a'\breve. <gis' b'>\breve. | <e' c''>\breve. <e' b'>\breve. | a'\breve. <gis' b'>\breve. }
 \new Staff { \clef bass \global \repeat unfold 2 { a\breve. g\breve. | f\breve. e\breve. | } }
 >>
>> }
