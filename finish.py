"""Attach navigation, render every leaf and write the coverage report."""
from pathlib import Path
import re, pymupdf as fitz
from PIL import Image, ImageDraw
pdf=fitz.open('build/book.pdf')
assert len(pdf)==296
toc=[]
for i,row in enumerate(Path('sections.tsv').read_text().splitlines()):
    n,title=row.split('\t')
    prefix=f'{i-2}. ' if 3<=i<18 else ('Appendix '+chr(65+i-18)+' · ' if 18<=i<22 else '')
    toc.append([1,prefix+title.replace('|',' '),int(n)])
pdf.set_toc(toc)
pdf.set_metadata(dict(title='Graduate Review of Tonal Theory',author='Steven G. Laitz and Christopher Bartlette',
                      subject='A Recasting of Common-Practice Harmony, Form, and Counterpoint',creator='XeLaTeX and LilyPond'))
pdf.set_page_labels([dict(startpage=0,prefix='Scan ',style='D'),dict(startpage=4,style='r'),dict(startpage=20,style='D'),dict(startpage=290,prefix='End ',style='D')])
pdf.save('graduate-review-of-tonal-theory.pdf',garbage=3,deflate=True)
doc=fitz.open('graduate-review-of-tonal-theory.pdf')
assert doc.get_toc()==toc
proof={}
for line in Path('review.tsv').read_text().splitlines():
    a,b,note=line.split('\t')
    for i in range(int(a),int(b)+1):proof[i]=note
report=['pdf_page\tlabel\ttext_lines\tengraved_music\tscan_layer\tproof']
for n,p in enumerate(doc,1):
    if (n-1)%20==0:
        grid=Image.new('RGB',(5*226,4*300),'#ccc')
        draw=ImageDraw.Draw(grid)
    src=Path(f'pages/{n:03}.tex').read_text()
    w,h=map(float,src.splitlines()[0].strip('}').split('}{')[1:])
    assert abs(p.rect.width-w)<.1 and abs(p.rect.height-h)<.1,n
    pm=p.get_pixmap(matrix=fitz.Matrix(1.2,1.2))
    im=Image.frombytes('RGB',(pm.width,pm.height),pm.samples)
    if n==293:assert p.get_images() and im.convert("L").getextrema()[0]<225
    if n not in [2,3,20,291,292,293,294]:assert im.convert('L').getextrema()[0]<175,n
    im.thumbnail((220,280))
    x=(n-1)%5*226;y=((n-1)%20)//5*300
    grid.paste(im,(x,y));draw.text((x,y+281),str(n),fill='black')
    if n%20==0 or n==296:grid.save(f'build/contact-{n:03}.jpg',quality=90)
    scores=re.findall(r'\\scorebox(?:\{[^}]+\}){4}\{([^}]+)\}',src)
    report.append('\t'.join([str(n),p.get_label(),str(src.count('\\rowtext')),','.join(scores),'yes' if '\\art{' in src else 'no',proof.get(n,'pending')]))
Path('coverage.tsv').write_text('\n'.join(report)+'\n')
print('Rendered',len(doc),'pages and verified',len(toc),'bookmarks.')
