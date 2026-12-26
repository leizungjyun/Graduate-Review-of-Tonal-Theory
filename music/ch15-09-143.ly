\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 532\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { r8 g''([ fis'' g'']) r g''([ f''']) f'''-! | r8 f'''([ f''!]) f''-! r f''([ es''']) es'''-! | r8 es'''([ es'']) es''-! r es''([ d''']) d'''-! | r8 d'''([ d'']) d''-! r d''([ bes'']) bes''-! }
lower = \absolute { \clef treble <b'! d'' f''>2^(_\( <c'' es''>)\) | <a' c'' es''>2^(_\( <bes'! d''>)\) | <g' bes' d''>2^(_\( <a' c''>)\) | <fis' a' c''>2^(_\( <g' bes'>)\) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
