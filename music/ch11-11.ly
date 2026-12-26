\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 492\pt }
global = { \omit Staff.TimeSignature \key es \major }
upper = \absolute { \slurUp <bes d' g'>8([ <bes d' f'> <bes d' as'> <bes d'>] << \new Voice { \voiceTwo g8[ g g] r } { \voiceOne \autoBeamOff f'4 es'8)  g' } >> \oneVoice |
<e' g' c'' e''>4(-.\pp <e' g' c'' e''>-.) <e' g' c'' e''>4. <e' c''>8( |
<f' d''>8-.[ <g' c'' e''>-. <as' c'' f''>-. <bes' c'' g''>-.)] <as' c'' as''>2~\sf |
as''8[ as''16( g''] f''16[ es''! d'' c''])
<< { bes'2~^\sf ( | bes'8[ b' bes' f'] es'4) r8 } \\ { r8 as'16(_\markup \italic "decresc."[ g'] f'[ es' d' c'] | bes4)\p d' es' } >> }
lower = \absolute { <bes,, bes,>8[ <bes,, bes,> <bes,, bes,> <bes,, bes,>] <es, bes,>[ <es, bes,> <es, bes,>] r |
<c e g c'>4(-. <c e g c'>-.) <c e g c'>4. c'8(-. |
<b c'>8-.[ <bes c'>-. <as c'>-. <e c'>-.)] <f c'>4. e,8( |
f,8[ g, as, a,)] bes,2 |
<< { bes,16([ c d es] f[ g as f] <es g>4) } \\ { bes,4 bes, es } >> es,8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
