\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 446\pt }
global = { \key bes \major \time 6/8 \omit Staff.TimeSignature }
\score { <<
\new Staff { \global g'4 g'8 bes'8.([ a'16) g'8] | f'8.[ g'16 f'8] d'4. | g'4 g'8 \slurDashed bes'8.([ a'16) g'8] | f'8.[ g'16 f'8] d'4. }
\addlyrics { Round yon vir -- gin Moth -- er and Child, Ho -- ly \set ignoreMelismata = ##t In -- fant so ten -- der and mild }
\addlyrics { Glo -- ries stream from heav -- en a -- far, Heav’n -- ly hosts sing al -- le -- lu -- "ia;" }
\new PianoStaff <<
 \new Staff { \global <es' g'>4 q8 << { bes'8.[ a'16 g'8] } \\ { es'4 <es' g'>8 } >> | <d' f'>8.[ <es' g'>16 <d' f'>8] <bes d'>4. | <es' g'>4 q8 << { bes'8.[ a'16 g'8] } \\ { es'4 <es' g'>8 } >> | <d' f'>8.[ <es' g'>16 <d' f'>8] d'4. }
 \new Staff { \clef bass \global <es bes>4 q8 << { bes4 bes8 } \\ { g8.[ f16 es8] } >> | <bes, bes>4 q8 <bes, f>4. | <es bes>4 q8 << { bes4 bes8 } \\ { g8.[ f16 es8] } >> | <bes, bes>4 q8 << { bes4. } \\ { bes,8[ d es] } >> }
>>
>> }
