\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 427\pt }
global = { \time 2/4 \partial 8 }
upper = \absolute { \tempo "Allegretto" c''16([\p e''] | g''8)[ g''16( a''] g''8)[ c'''-.] | a''-.[ g''-. f''-. e''-.] | d''-.[ g''-. a''-. b''-.] | c'''16([ d''' c''' b''] c'''8-.) c''16\mf[ e''] }
lower = \absolute { r8 \clef treble <c' e'>8-.[ <c' e'>-. <c' e'>-. <c' e'>-.] | <c' f'>8-.[ <c' e'>-. d'-. c'-.] | <g f'>8-.[ <g f'>-. <g f'>-. <g f'>-.] | <c' e'>8-.[ <c' e'>-. <c' e'>-.] r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
