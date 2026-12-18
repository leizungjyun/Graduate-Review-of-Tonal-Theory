\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 559\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { fis''16([ c'' g'' c'' g'' c''] g''[ c'' f''! c'' e'' c'']) | a''([ \f gis'' a'' bes'' a'' g''!] f''[\p e'' d'' c'' b'! c''] | b'[ c'' d'' c'' b' a'] g'4) r8 | << { g'4\f c''8 \acciaccatura d''8 c''8[ b' c''] } \\ { e'4. e' } >> }
lower = \absolute { \clef treble dis'8([ e' e']) e'([ d'! c']) | <cis' a'>4.( d'8) r fis'( | g'4) r8 \clef bass g16([ a g f! e d]) | c8([ g c']) c([ g c']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
