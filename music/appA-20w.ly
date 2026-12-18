\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 570\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { e''4( d''8\trill c''4) r8 | b''16([ c'' c''' c'' c''' c''] c'''[ c'' b'' c'' a'' c'']) | fis''16([ c'' g'' c'' g'' c''] g''[ c'' f''! c'' e'' c'']) | a''([ \f gis'' a'' bes'' a'' g''!] f''[\p e'' d'' c'' b'! c'']) }
lower = \absolute { \mergeDifferentlyDottedOn \clef treble << { c'8_([ f' f']) c'_( [ e' e']) } \\ { c'4. c' } >> | gis'8([ a' a']) a'([ g'! f']) | dis'8([ e' e']) e'([ d'! c']) | <cis' a'>4.( d'8) r fis' }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
