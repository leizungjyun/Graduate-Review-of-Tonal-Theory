"""Create editable page sources once. Do not overwrite hand corrections."""
import pymupdf as f,glob,re,numpy as np
from PIL import Image
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
scan=glob.glob('../Grad*')[0]
def escape(t):
 return ''.join({'\\':r'\textbackslash{}','^':r'\textasciicircum{}','~':r'\textasciitilde{}'}.get(c,'\\'+c if c in '$%&_#{}' else c) for c in t)
def page(n):
 dest=Path(f'pages/{n:03}.tex')
 if dest.exists():return
 d=f.open(scan);p=d[n-1];w,h=p.rect.width,p.rect.height
 z=2.5
 pm=p.get_pixmap(matrix=f.Matrix(z,z),colorspace=f.csGRAY)
 a=np.frombuffer(pm.samples,dtype=np.uint8).reshape(pm.height,pm.width).copy()
 lines=[]
 for b in p.get_text('dict',flags=0)['blocks']:
  for l in b['lines']:
   x,y,r,u=l['bbox'];t=''.join(s['text'] for s in l['spans']).strip()
   if t:lines.append((y,x,r,u,t))
 out=[fr'\leaf{{{n:03}}}{{{w:.1f}}}{{{h:.1f}}}']
 if n in (1,4,293,295,296):
  out.append(fr'\art{{{n:03}}}')
  p.get_pixmap(matrix=f.Matrix(z,z)).save(f'pages/{n:03}.jpg',jpg_quality=92)
 elif n not in (2,3,5,6,7,23,292,293,294,295):
  ink=a<169
  for y,x,r,u,t in sorted(lines):
   ht=u-y;wd=r-x
   if not 6.6<ht<21 or wd<4:continue
   head=y<42 and n>=9 and ht<11
   cap=wd<100 and bool(re.match('(?i)example *[0-9]',t))
   if not (head or cap or (n>=278 and len(t)>=3) or (ht>=8.3 and (wd>68 or len(t)>7)) or (n<=20 and wd>18)):continue
   if not head and (sum(c.isalpha() for c in t)<len(t)*.48 or re.search(r'[|_=<>{}]|[a-zA-Z]{25}',t)):continue
   if not .25<wd/(ht*len(t))<.84 and not head: continue
   L=max(0,round(x*z)-3);R=round(r*z)+2
   def cut(v):
    mid=round(v*z);k=max(0,mid-5)
    count=ink[k:mid+6,L:R].sum(1)
    return k+int(np.argmin(count+abs(np.arange(len(count))+k-mid)*.7))
   T,B=cut(y),cut(u)
   if B-T<ht*z*.72 or B>=len(a):continue
   if max(ink[T,L:R].mean(),ink[B,L:R].mean())>.047:continue
   if ink[T:B,L:R].sum(1).max()>.78*(R-L):continue
   if ink[T:B,L:R].mean()<.02:continue
   a[max(T-3,0):B+4,max(0,L-2):R+3]=255
   style='b' if cap or ht>13 and len(t)<54 or t.startswith('EXAMPLE') else 'r'
   size=8 if head else (10.5 if 8.3<=ht<=13.2 and 21<=n<278 else round(ht,1))
   if cap:t=re.sub(r'(?i)^example *(?=\d)','EXAMPLE ',t)
   out.append(fr'\rowtext{{{x:.1f}}}{{{(T+B)/2/z+size*.27:.1f}}}{{{wd:.1f}}}{{{size}}}{{{style}}}{{{escape(t)}}}')
  a=np.clip((a.astype(float)-50)*1.65,0,255).astype('uint8')
  a[a>232]=255
  Image.fromarray(a).save(f'pages/{n:03}.png',compress_level=2)
  out.insert(1,fr'\art{{{n:03}}}')
 out.append(r'\endleaf')
 dest.write_text('\n'.join(out)+'\n')
if __name__=='__main__':
 with ProcessPoolExecutor(4) as pool:list(pool.map(page,range(1,297)))
