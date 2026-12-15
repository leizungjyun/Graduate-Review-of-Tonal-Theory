\version "2.24.4"
\include "common.ily"
leadIn = { }
settings = { \key des \major \time 3/4 \partial 4 }
firstViolin = \absolute {
 r4 | R2.^\markup { "42  D♭!" } | R2. | R2. |
 r8 as''8(\p ges'' f'' es'' des'') | c''( bes' c'' des'' es'' f'') |
 ges''( as'' bes'' c''' des''' es''') |
}
secondViolin = \absolute {
 as4\p^"arco" | des'2.\< | es'2.\! | \acciaccatura des'8 c'4(\> bes c')\! |
 des'2.\< | es'2. | \acciaccatura des'8 c'4(\> bes c')\! |
}
violaPart = \absolute {
 r4 | f2.\p^"arco"\< | ges2.\! | es4(\> des es)\! |
 f2.\< | ges2. | es4(\> des es)\! |
}
celloPart = \absolute { r4 | des,\p des des | \repeat unfold 5 { des, des des | } }
\include "quartet.ily"
