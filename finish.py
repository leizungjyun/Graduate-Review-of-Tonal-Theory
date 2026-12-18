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
links={}
for n in range(9,15):
    src=Path(f'pages/{n:03}.tex').read_text()
    entries=re.findall(r'\\entry\{(\d+)\}\{(\d+)\}\{(\d+)\}\{[\d.]+\}\{.\}\{(\d+|xi)\}',src)
    links[n]=[]
    page=pdf[n-1]
    for left,base,width,label in entries:
        x,y,w=map(int,(left,base,width))
        dest=14 if label=='xi' else int(label)+19
        assert 14<=dest<290
        page.insert_link(dict(kind=fitz.LINK_GOTO,page=dest,to=fitz.Point(0,0),
                              **{'from':fitz.Rect(x,y-10,x+w,y+2)}))
        links[n].append(dest)
assert sum(map(len,links.values()))>170
contents_count=sum(map(len,links.values()))
for n in range(283,291):
    page=pdf[n-1]
    links[n]=[]
    for x,y,right,bottom,word,*_ in page.get_text("words"):
        ref=re.fullmatch(r'(\d+)(?:–\d+)?[.,]?',word)
        if not ref or y<40 or bottom>670:
            continue
        if n in (289,290) and word.startswith('5–6'):  # figures in sequence names
            continue
        dest=int(ref[1])+19
        assert 20<=dest<282,(n,word)
        page.insert_link(dict(kind=fitz.LINK_GOTO,page=dest,to=fitz.Point(0,0),
                              **{'from':fitz.Rect(x,y,right,bottom)}))
        links[n].append(dest)
pdf.set_metadata(dict(title='Graduate Review of Tonal Theory',author='Steven G. Laitz and Christopher Bartlette',
                      subject='A Recasting of Common-Practice Harmony, Form, and Counterpoint',creator='XeLaTeX and LilyPond'))
pdf.set_page_labels([dict(startpage=0,prefix='Scan ',style='D'),dict(startpage=4,style='r'),dict(startpage=20,style='D'),dict(startpage=290,prefix='End ',style='D')])
pdf.save('graduate-review-of-tonal-theory.pdf',garbage=3,deflate=True)
doc=fitz.open('graduate-review-of-tonal-theory.pdf')
assert doc.get_toc()==toc
for n,targets in links.items():
    assert [link['page'] for link in doc[n-1].get_links()]==targets
print('Verified',contents_count,'contents links and',sum(map(len,links.values()))-contents_count,'index links.')
proof={}
for line in Path('review.tsv').read_text().splitlines():
    a,b,note=line.split('\t')
    for i in range(int(a),int(b)+1):proof[i]=note
music=set()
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
    scores=[]
    for left,base,width,height,name in re.findall(
            r'\\scorebox\{([\d.]+)\}\{([\d.]+)\}\{([\d.]+)\}\{([\d.]+)\}\{([^}]+)\}',src):
        x,y,dx,dy=map(float,(left,base,width,height))
        assert 0<=x<x+dx<=w and 0<=y-dy<y<=h,(n,name)
        scores.append(name)
        music.add(name)
    assert len(scores)==src.count(r'\scorebox'),n
    assert bool(p.get_images())==(n in (1,4,293,295,296)),n
    if n==63:
        assert 'in E major' in p.get_text() and 'ch03-07a' in scores
    report.append('\t'.join([str(n),p.get_label(),str(src.count('\\rowtext')+src.count('\\entry{')+src.count('\\ix{')),','.join(scores),'yes' if p.get_images() else 'no',proof.get(n,'pending')]))
assert music=={p.stem for p in Path('music').glob('*.ly') if p.stem!='clef'}
print('Verified page placement of',len(music),'distinct engraved scores.')
Path('coverage.tsv').write_text('\n'.join(report)+'\n')
print('Rendered',len(doc),'pages and verified',len(toc),'bookmarks.')
