import re,sys,json
MRE=re.compile(r'^(?:(EK|Ek)\s+)?(?:(GEÇİCİ|Geçici)\s+)?(?:MADDE|Madde)\s+(\d+(?:/[A-ZÇĞİÖŞÜa-z])?)\s*[-–—]\s*',re.U)
def blocks(path):
    txt=open(path,encoding='utf-8').read().replace('\xa0',' ')
    bl=[re.sub(r'\s+',' ',b).strip() for b in re.split(r'\n\s*\n',txt)]
    return [b for b in bl if b]
def articles(path):
    bl=blocks(path); out=[]; cur=None; prevs=[]
    for b in bl:
        m=MRE.match(b)
        if m:
            if cur: out.append(cur)
            head=''
            # heading: last short block(s) before
            for p in reversed(prevs[-2:]):
                if len(p)<90 and not p.startswith(('Yayımlandığı','(','Yürürlük')) and not re.match(r'^([a-zçğıöşü]{1,2}|\d+)\)',p) and not p.endswith(('.',';',':')) and not re.match(r'^(BİRİNCİ|İKİNCİ|ÜÇÜNCÜ|DÖRDÜNCÜ|BEŞİNCİ|ALTINCI|YEDİNCİ|SEKİZİNCİ|DOKUZUNCU|ONUNCU|ON|YİRMİ|OTUZ|KIRK|ELLİ)\b|KISIM|BÖLÜM|KİTAP',p):
                    head=p; break
                else: break
            cur={'no':m.group(3),'ek':bool(m.group(1)),'gecici':bool(m.group(2)),'head':head,'text':b[m.end():]}
            prevs=[]
        else:
            item=re.match(r'^(\(\d+\)|[a-zçğıöşü]{1,2}\)|\d+\)|[A-ZÇĞİÖŞÜ]\)|\(Ek|\(Değişik|\(Mülga|-)',b)
            if cur and (item or not (len(b)<90 and not b.endswith(('.',';',':')))) :
                cur['text']+=' '+b
            elif cur and prevs==[] and len(b)<90 and b.endswith(('.',';')):
                cur['text']+=' '+b
            prevs.append(b)
    if cur: out.append(cur)
    return out
if __name__ == "__main__":
    a=articles(sys.argv[1])
    for x in a[:int(sys.argv[2]) if len(sys.argv)>2 else 8]:
        print(x['no'],x['ek'],x['gecici'],'|',x['head'],'|',x['text'][:220])
    print(len(a))
