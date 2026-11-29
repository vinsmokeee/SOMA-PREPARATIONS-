import sys,re
def paras(text):
    lines=[l.rstrip() for l in text.split('\n') if l.strip() and not re.search(r'Page \d+ of|PAPER I: ENGLISH',l)]
    w=max(len(l.strip()) for l in lines)
    out=[];cur=''
    for l in lines:
        s=l.strip(); cur=(cur+' '+s).strip()
        if len(s)<w*0.8 or re.match(r'^[A-Z][^.]{0,60}$',s):
            out.append(cur);cur=''
    if cur: out.append(cur)
    return '\n\n'.join(re.sub(r'\s+',' ',p) for p in out)
if __name__=='__main__':
    t=open(sys.argv[1]).read(); a=t.index(sys.argv[2]); b=t.index(sys.argv[3],a)
    print(paras(t[a:b]).replace('’',"'").replace('‘',"'").replace('“','"').replace('”','"').replace('–','-'))
