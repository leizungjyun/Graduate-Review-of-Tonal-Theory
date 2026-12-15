\paper { indent = 0 }
global = { \time 6/8 \key aes \major }
opening = \absolute { r4 r8 | R2.*3 | }
answer = \absolute {
 << { R2. | R2. | R2. | } \\
    { r4 r8 es'4. | aes'4._\markup { \italic "sempre" \dynamic p } f' | bes' g' | } >>
}
leftReply = \absolute { c'4.~ c'8 aes g | f g es d es f | g aes f e f g | }
