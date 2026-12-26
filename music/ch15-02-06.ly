\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \time 3/4 \key e \minor \omit Staff.TimeSignature }
upper = \absolute { << { e'2 e'8(^\<[ fis'^\!] | \override Script.padding = #1.2 a'8--\arpeggio^\>[ g'-- fis'-- e'--\!] fis'--[ \slurDown \acciaccatura a' \slurNeutral g'--] | e'2) e''8^([ fis''] | g''4 fis''8[ e''] d''[ e''] | fis''2) c''8^([ d''] | e''4 d''8[ c''] b'[ c'']) } \\ { r4 <e ais>2 | <a! dis'>2.\arpeggio | r4 <g b>2 | <a' c''>2. | <g' b'>2. | <fis' a'>2. } >> }
lower = \absolute { r4 <fis,, fis,>2 | <b,, b,>2.\arpeggio | r4 <e,, e,>2 | e'8([ fis'] g'4 fis'8[ e'] | d'8[ e'] fis'4-> e'8[ d']) | c'8([ d'] e'4 d'8[ c']) }
\score { \new PianoStaff \with { connectArpeggios = ##t  \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
