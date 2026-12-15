import pymupdf as f,glob,sys
d=f.open(sys.argv[1] if sys.argv[1]!='scan' else glob.glob('../Grad*')[0])
for arg in sys.argv[2:]:
 n,z,*box=map(float,arg.split(','))
 p=d[int(n)-1];p.get_pixmap(matrix=f.Matrix(z,z),clip=f.Rect(box) if box else None).save(f'/tmp/page{int(n)}.png')
