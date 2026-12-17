\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
upper = \absolute { << { gis''4-. gis''2-- | r4 r\fermata e'8(^\markup \bold "Tempo I"\p[ fis'] \bar "||" \key e \minor  | g'4 fis'8[ e' fis' g'] | e'2) e'8(^\<[ fis'^\!]) } \\ { e''4 e''2 | s2. | c'2. | r4 b2 } >> }
lower = \absolute { \clef treble b'8([ e' b' e' b' e']) | b'8-.\< [^\markup \italic "rit." e'-.\!] b'4_\markup \italic "lunga"_\fermata r \clef bass \bar "||" \key e \minor <a, e>2. | r4 <g, e>2 }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
