\version "2.24.4"
\include "common.ily"
\paper {
  indent = 0
  paper-width = 465\pt
  paper-height = 690\pt
  page-breaking = #ly:one-page-breaking
  system-system-spacing.basic-distance = #15
}
global = { \key g \major \time 3/4 }
upper = \absolute {
  \tempo "Allegro"
  r16 g''[ fis'' e''] d''[ c'' b' a'] g'8[ g''] |
  fis''[ a''] d''[ fis''] g''[ b'] |
  c''[ e''] fis'[ a'] d'[ c''] |
  <d' g' b'>4 r r | \break
  r16 g'[ a' b'] c''[ d'' e'' fis''] g''8[ b'] |
  cis''[ e''] a'[ fis'] g'[ e'] |
  fis'[ d''] e'[ d''] a'[ cis''] |
  <fis' a' d''>2. \bar ":|." \break
  \repeat volta 2 { \bar ".|:"
    r8 g' b'[ d''] g''[ d''] |
    e''4 d''16[ c'' b' a'] g'[ fis' e' d'] |
    r16 a'[ b' cis''] d''[ e'' fis'' g''] a''8[ e''] |
    fis''4 e''16[ d'' c''! b'] a'[ g' fis' e'] | \break
    r16 b'[ cis'' dis''] e''[ fis'' g'' a''] b''8[ fis''] |
    g''[ b''] e''[ b'] c''[ a'] |
    g'[ e''] fis'[ e''] b'[ dis''] |
    <g' b' e''>2. | \break
    r16 a'[ b' cis''] d''[ e'' fis'' g''] a''8[ e''] |
    <a' d'' fis''>2. |
    r16 g'[ a' b'] c''[ d'' e'' fis''] g''8[ d''] | \break
    e''16[ a' b' c''] d''[ e'' fis'' g''] a''8[ e''] |
    fis''16[ d'' e'' fis''] g''[ a'' b'' c'''] d'''8[ a''] |
    b''[ d'''] g''[ b''] d''[ f''!] |
    e''8[ g''16 fis''!] e''[ d'' c'' b'] a'[ g' fis' e'] | \break
    fis'8[ a'] d'[ b] c'[ a] |
    b[ g'] a[ g'] d'[ fis'] |
  }
  \alternative {
    { <b d' g'>2. }
    { <b d' g'>2. }
  }
  \bar "|."
}
lower = \absolute {
  <g b>4. a8 b[ c'] |
  <d d'>4 b g |
  a d fis |
  g,8[ a,16 b,] c[ d e fis] g8[ d] |
  b,4 g, e |
  a,4. a8 b[ cis'] |
  d'[ b] g4 a |
  d8[ e16 fis] g[ a b cis'] d'8[ d] |
  <g b>2 b,4 |
  <c c'>2. |
  <cis cis'> |
  <d d'> |
  <dis dis'> |
  <e e'>4 g a |
  b8[ c'] a4 b |
  r16 e[ fis g] a[ b cis' dis'] e'8[ b] |
  cis'2. |
  r16 d'[ cis' b] a[ g fis e] d8[ c'!] |
  <b d'>2. |
  c'2 cis'4 |
  d' d fis |
  g b b, |
  << { r4 e c'~ | c'4 b8[ g] a[ fis] } \\ { c2. | d2. } >> |
  g8[ e] c4 d |
  g,8[ a,16 b,] c[ d e fis] g8[ a] |
  g,2.
}
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
