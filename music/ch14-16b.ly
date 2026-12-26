\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 494\pt }
global = { \time 6/8 \key e \minor \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble r4. dis''8([ c'' fis''!~\sf] | fis''2.)\> | fis''8(\p[ dis'' a''~\sf] a''4.~\> | a''2.)\p |
g''8.\(\<[ e''16 g'' e''\!] dis''4.~\> | dis''16\)\![\< e''( fis'' e'' g'' e'')\!] e''8(\> dis''4)\! | e''16([ dis'' e'' fis'' g'' b']) }
 \new Staff { \global \clef treble R2. | c''4.(\p b'!4.) | dis'8(\p[ b fis'~\sf] fis'4.~\> | fis'2.)\p |
g'4.(\< a'8\![\> c''16 b' fis' a')]\! | g'4\< g'8(\! a'16)[\> a'( c'' b' fis' a')]\! | g'8 r r }
 \new Staff { \global \clef alto fis'!8([ dis' a'~\sf] a'4.~\> | a'2.)\p | R2. | dis2.\p |
e4\< e8(\! fis4\> c'16[ b)]\! | b4(\< e8\! fis4\> c'16[ b)]\! | b8 r r }
 \new Staff { \global \clef bass R2. | dis'2.\p | r4. a,8(\p[\< fis, c~\f] | c4.\> b,4.)\! | << { b,2.~ | b,2. } \\ { s4.\< s4.\> | s4.\< s4.\> s1*0\! } >> | e8 r r }
>> }
