\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 506\pt }
\score { \new Staff { \omit Staff.TimeSignature c'16[ e' g' b'] a'[ g' fis' e'] dis'[ b' fis' dis'] b[ c' a b] | \noBreak
g16[ e'32 fis' g'16 b'] e''[ fis'' d'' e''] c''32[ e'' d''16 c'' b'] a'[ b' g' a'] | \noBreak
fis'16[ d'32 e' fis'16 a'] d''[ e'' c'' d''] b'16[ g'32 a' b'16 d''] g''[ a'' fis'' g''] | \noBreak
e''[ g'' e'' b'] c''[ e' g' c''] } }
