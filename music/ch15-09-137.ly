\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 475\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { <es''! es'''!>8([\fp <c'' c'''>) <a' a''>-! <a' a''>-!] <es'' es'''>8([\fp <c'' c'''>) <a' a''>-! <a' a''>-!] | <bes' bes''>8-![ <c'' c'''>-! <d'' d'''>-! <es'' es'''>-!] <e''! e'''!>([\f <f'' f'''>) <e'' e'''>( <f'' f'''>)] }
lower = \absolute { \clef treble a16[\fp f' c'! f'] es'[ f' es' f'] a16[\fp f' c' f'] es'[ f' es' f']  | d'16[ f' a f'] bes[ f' c' f'] cis'[\f f' d' f'] cis'[ f' d' f']\clef bass  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
