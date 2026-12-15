\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 446\pt }
\score { \new Staff { \omit Staff.TimeSignature \cadenzaOn \key g \major
 <a' c'' e''>1 <a' c'' e'' g''> \bar "||" <c' e' g'> <c' e' g' b'> \bar "||"
 \key g \minor <a' c'' es''> <a' c'' es'' g''> \bar "||" <c' es' g'> <c' es' g' bes'> \bar "||" } }
