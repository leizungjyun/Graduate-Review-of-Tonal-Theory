\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 425\pt }
global = { \key d \major \time 3/4 \omit Staff.TimeSignature \partial 4 }
upper = \absolute { \bar ".|:" << { a'8.[ a'16] | a'4 b' cis''8.[ cis''16] | cis''4 d'' e''8.[ e''16] | e''8[ fis''] g''4 fis'' | fis'' e'' a''8.[ a''16] | a''4 gis'' g''!8.[ g''16] | g''4 fis'' f''! | f''! e'' d'' | d'' cis'' a''8.[ g''16] } \\ { fis'8.[ fis'16] | fis'4 g' e'8.[ e'16] | e'4 fis' cis'8.[ cis'16] | cis'8[ d'] e'4 d' | d' cis' a' | b'2 cis''4 | d''2 d''4 | d''2 f'!4 | f'! e' s } >> }
lower = \absolute { r4 | a2 r4 | a,2 r4 | a,4 cis d | a,2 r4 | a2.~ | a2. | gis2. | a2 r4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
