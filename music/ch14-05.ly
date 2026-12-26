\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 444\pt }
\score { \new StaffGroup <<
 \new Staff { \clef treble \time 4/4 \tempo "Grave" r4^\markup { \bold Soprano \dynamic p \italic "sost." } e'2 e'4 | a'2 b' | c''1 | r4 cis''2 cis''4 | d''2 dis'' | \cadenzaOn e''\breve \bar "||" }
 \addlyrics { Since by man came death, since by man came death, __ }
 \new Staff { \clef treble \time 4/4 r4^\markup { \bold Alto \dynamic p \italic "sost." } c'2 c'4 | d'2 f' | e'1 | r4 e'2 e'4 | d'2 a' | \cadenzaOn a'2( gis'4 fis' gis'1) \bar "||" }
 \addlyrics { Since by man came death, since by man came death, __ }
 \new Staff { \clef "treble_8" \time 4/4 r4^\markup { \bold Tenor \dynamic p \italic "sost." } a2 a4 | a2 d' | c'1 | r4 bes2 bes4 | a2. b!4 | \cadenzaOn c'2( b4 a b1) \bar "||" }
 \addlyrics { Since by man came death, since by man came death, __ }
 \new Staff { \clef bass \time 4/4 r4^\markup { \bold Bass \dynamic p \italic "sost." } a,2 a,4 | f2 d | a1 | r4 g2 g4 | fis2 f! | \cadenzaOn e\breve \bar "||" }
 \addlyrics { Since by man came death, since by man came death, __ }
>> }
