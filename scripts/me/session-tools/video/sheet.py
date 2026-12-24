import sys,subprocess
from PIL import Image
out,w,h,*fs=sys.argv[1:]; w,h=int(w),int(h)
import math; cols=min(8,len(fs)); rows=math.ceil(len(fs)/cols)
S=Image.new('RGB',(cols*(w+8),rows*(h+8)),'#888')
for i,f in enumerate(fs):
    im=Image.open(f).convert('RGB'); r=w/im.width; im=im.resize((w,int(im.height*r))).crop((0,0,w,h)); S.paste(im,((i%cols)*(w+8),(i//cols)*(h+8)))
S.save(out)
