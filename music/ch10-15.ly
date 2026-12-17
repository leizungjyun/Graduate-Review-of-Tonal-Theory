\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 153\pt }
\score { \new Staff { \omit Staff.TimeSignature \cadenzaOn \key b \minor << { b'8[ cis'' d'' e'' fis''] } \\ { <b d' fis'>8[ <ais e' fis'> <b d' fis'> <cis' g' a'> <d' fis' a'>] } >> } }
