\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \key g \major \time 3/4 \partial 4 }
upper = \absolute { <g' b' d'' g''>4(\f\> | <g' c'' e''>4)\! <g' c'' e''> <g' c'' e''>( | <g' b' d''>) <g' b' d''> << { d''4^( | c''8)[( e'') e''( d'')] c''4 } \\ { <g' b'>4_( | fis'4) fis' fis' } >> | g'8([ b') b'( a']) <g' b' d'' g''>4(\fz | <g' c'' e''>4)\! <g' c'' e''> <g' c'' e''>( | <g' b' d''>) <g' b' d''> << { d''4^( | c''8)[( e'') e''( d'')] c''4 } \\ { <g' b'>4_( | fis'4) fis' fis' } >> | <g' b'>2 \bar ":|."  }
lower = \absolute { <g b d'>4( | <c' e'>4) <g c' e'> <e c' e'>( | <g b>) <d g b> <b, g b> | <d, d> <d a d'> <d a d'> | g, <g b d'> <g b d'>( | <c' e'>4) <g c' e'> <e c' e'>( | <g b>) <d g b> <b, g b> | <d, d> <d a d'> <d a d'> |  <g d'>2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
