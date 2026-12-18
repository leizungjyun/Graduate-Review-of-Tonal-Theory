\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 605\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { c'''16([ b'' a'' g'' fis'' e''] d''[ e'' d'' c'' b' c''] | b'[ g'' fis'' g'' b' g''] c''[ g'' fis'' g'' c'' g''] | d''[ g'' fis'' g'' d'' g''] e''[ g'' fis'' g'' e'' g''] | fis''[ d''' cis''' d''' fis'' d'''] g''[ d''' cis''' d''' g'' d''']) }
lower = \absolute { \clef treble <a' c''>4-! r8 <fis' a'>4-! r8 | g'4-! g'8-! a'4-! a'8-! | b'4-! b'8-! c''4-! cis''8-! | d''4-! d'8-! e'4-! e'8-! }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
