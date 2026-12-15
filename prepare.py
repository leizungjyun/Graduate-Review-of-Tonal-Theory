from pathlib import Path
import pymupdf as f
import numpy as np
for s in list(Path('music').glob('*.ly'))+list(Path('build').glob('note-*.ly')):
 doc=f.open(f'build/{s.stem}.pdf')
 assert len(doc)==1
 p=doc[0]
 pm=p.get_pixmap(matrix=f.Matrix(2,2),colorspace=f.csGRAY)
 y,x=np.where(np.frombuffer(pm.samples,dtype=np.uint8).reshape(pm.height,-1)<240)
 p.set_cropbox(f.Rect(max(0,x.min()/2-1),max(0,y.min()/2-1),min(p.rect.width,x.max()/2+1),y.max()/2+1))
 print(s,p.rect)
 doc.save(f'build/{s.stem}-tight.pdf')
Path('build/order.tex').write_text(''.join(f'\\input{{pages/{n:03}}}\n' for n in range(1,297)))
