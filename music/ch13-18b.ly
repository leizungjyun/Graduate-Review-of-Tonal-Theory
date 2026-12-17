\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 448\pt }
global = { \key bes \major \time 3/4 }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble \tempo "Trio" d''2-.(\pp d''4-.) | d''2-.( d''4-.) | \bar ".|:" d''2-.(\ppp d''4-.) | d''2-.( d''4-.) | es''8 r8 f''8([ g''] f'') r | r4 f''8([ g''] f'') r | d''2-.( d''4-.) | d''2-.( d''4-.) | c''8 r8 f''8([ g''] f'') r | r4 f''8([ g''] f'') r }
 \new Staff { \global \clef treble d'2-.(\pp d'4-.) | d'2-.( d'4-.) | \bar ".|:" bes'2-.(\ppp bes'4-.) | bes'2-.( bes'4-.) | c''4-. r r | f'-. r r | bes'2-.( bes'4-.) | bes'2-.( bes'4-.) | a'4-. r r | f'-. r r }
 \new Staff { \global \clef alto R2.*2 \bar ".|:" f'2-.(\ppp f'4-.) | f'2-.( f'4-.) | f'4-. r r | c'-. r r | f'2-.( f'4-.) | f'2-.( f'4-.) | f'4-. r r | a-. r r }
 \new Staff { \global \clef bass R2.*2 \bar ".|:" bes2-.(\ppp bes4-.) | bes2-.( bes4-.) | a4-. r r | a-. r r | bes2-.( bes4-.) | bes2-.( bes4-.) | f4-. r r | f-. r r }
>> }
