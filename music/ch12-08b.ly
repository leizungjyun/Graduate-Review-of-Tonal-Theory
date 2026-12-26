\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 452\pt }
global = { \time 2/4 \omit Staff.TimeSignature  }
upper = \absolute { g''8[ g''16( a''] g''8)[ c'''-.] | a''-.[ g''-. f''-. e''-.] | d''8-.[\< g''-. a''-. b''-.] | c'''4--\! r8 \bar ":|.|:" \partial 8 <c'' e''>8(\mp |
<d'' f''>8[ <b' d''>_\markup \italic "cresc." <c'' e''> <d'' f''>] |
<e'' g''>8.[\sf <f'' a''>16 <e'' g''>8-.)] c'''8-. }
lower = \absolute { \clef treble <c' e'>8-.[ <c' e'>-. <c' e'>-. <c' e'>-.] | <c' f'>8-.[ <c' e'>-. <c' a'>-. <c' g'>-.] | <g f'>8-.[ <g f'>-. <g f'>-. <g f'>-.] | <c' e'>8-.[ <c' e'>-. <c' e'>-.] \partial 8 r8 |
g8([ <f' g'> <e' g'> <d' f'>]) | << { c'8[ <e' g'> <e' g'>] e' } \\ { c'4. c'8 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
