\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \time 2/4 \omit Staff.TimeSignature  }
upper = \absolute { a''8-.[\> <c'' g''>-. <b' f''>-. <c'' e''>-.\!] |
<b' d''>8-.[\p <b' d''>16( <c'' e''>] <b' d''>8-.)\noBeam <c'' e''>( |
<d'' f''>[ <b' d''> <c'' e''> <d'' f''>] |
<e'' g''>8.[ <f'' a''>16 <e'' g''>8-.)] c'''8-.\f |
a''-.[ a''-.] c'''16([ b'' a'' b''] | c'''4--) r8 \bar ":|."  }
lower = \absolute { \clef treble f'8-.[ e'-. d'-. c'-.] | g'-.[ g'-. g'-.] r |
g[ <f' g'> <e' g'> <d' f'>] | << { c'8[ <e' g'> <e' g'>] e' } \\ { c'4. c'8 } >> |
f'8-.[ f'-. <g f'>-. <g f'>-.] | <c' e'>8-.[ <c' e'>-. <c' e'>-.]  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
