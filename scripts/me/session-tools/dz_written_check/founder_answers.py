"""Founder's answers of 23 Dec 2026 to the numbered Dzongkha doubts, applied live (exact old text must match)."""
import json,subprocess,csv
def run(s):
    r=json.loads(subprocess.run(['curl','-s','https://api.supabase.com/v1/projects/ihmyqurrogrodtodxfef/database/query','-H','Authorization: Bearer x','-H','Content-Type: application/json','-d','@-'],input=json.dumps({'query':s}),capture_output=True,text=True,check=True).stdout); assert isinstance(r,list),r; return r
q=lambda s:'$dz$'+s+'$dz$'
CB=[('ཐོན་རླུང་ ཀླད་ཀོར་','ཀར་བཱོན་བར་གནས་'),('ཐོན་རླུང་ཀླད་ཀོར་','ཀར་བཱོན་བར་གནས་')]
E={ # id: (answer edits, guide edits, new flag note or None = flag cleared, why)
'818ce795':([('འོད་ལ་ཁ','ཨོ་ལ་ཁ'),('ལྕང་སྤྱི་སྤྱི','ལྕང་ཇི་ཇི')],)*2+(None,'Founder: spelling of Olakha and Changjiji'),
'6ef79166':([],[],None,'Founder: the car nearly hit the cattle (answer already said so)'),
'7329ded9':([],[('ཁེན་ཇ་ གྱོན་ (བྱ་ཚིག་གཉིས་ བརྗེ་སོར)','ཁེན་ཇ་ གྱོན་ (བྱ་ཚིག་གཉིས་ བརྗེ་སོར། ཁེན་ཇ་གི་ཚབ་ ཀོཊ་ བྲིས་རུང་ འགྲིག)')],None,'Founder: the verbs are བཙུགས for trousers and གྱོན for a coat; ཀོཊ also accepted'),
'499e974c':(CB,CB,None,'Founder: term for carbon neutral'),
'f69bdf08':([('ཀར་བོན','ཀར་བཱོན')],)*2+('keep','Founder: same spelling of carbon'),
'c525a660':([('རྣམ་ཐར་གྱི་ ལོ་ཐོ་ལྟར་ སྤྱི་ལོ་ ༡༦༢༩ལུ་ འགོ་བཙུགས་ཏེ་ སྤྱི་ལོ་ ༡༦༣༠ལུ་ ལེགས་གྲུབ་སོང་བས་ ལོ་ གཅིག་ དེ་ཅིག་ (ལོ་ངོ་ གཉིས་ཀྱི་ ནང་) འགོར་ཡི། རྗེ་མཁན་པོ་ དགེ་འདུན་རིན་ཆེན་གྱི་ ལྷོའི་ ཆོས་འབྱུང་ ནང་ ལེགས་གྲུབ་སོང་བའི་ ལོ་ ལྕགས་ལུག་ (༡༦༣༡) ཞབས་དྲུང་ དགུང་ལོ་ སོ་བརྒྱད་ སྐབས་ ཟེར་ བཀོད་ཡོདཔ་ལས་ དེ་ལྟར་ རྩིས་པ་ཅིན་ ལོ་ངོ་ གཉིས་ དེ་ཅིག་ འགོར།',
 'སྤྱི་ལོ་ ༡༦༢༩ལུ་ འགོ་བཙུགས་ཏེ་ སྤྱི་ལོ་ ༡༦༣༡ ལྕགས་ལུག་ ལོ་ལུ་ ལེགས་གྲུབ་སོང་བས་ ལོ་ངོ་ གཉིས་ དེ་ཅིག་ འགོར་ཡི། འདི་ རྗེ་མཁན་པོ་ དགེ་འདུན་རིན་ཆེན་གྱི་ ལྷོའི་ ཆོས་འབྱུང་ ནང་ཡང་ ཞབས་དྲུང་ དགུང་ལོ་ སོ་བརྒྱད་ སྐབས་ ཟེར་ བཀོད་ཡོད།'),
 ('ལེགས་གྲུབ་པའི་ སྤྱི་ལོ་ ༡༦༣༠ལུ་ དགུང་ལོ་ སོ་བདུན་ བཞེས། འབྲུག་ལུ་ བྱོན་ཏེ་ ལོ་ བཅུ་གསུམ་པ་དང་ བཅུ་བཞི་པ་ཨིན།','ལེགས་གྲུབ་པའི་ སྤྱི་ལོ་ ༡༦༣༡ལུ་ དགུང་ལོ་ སོ་བརྒྱད་ བཞེས། འབྲུག་ལུ་ བྱོན་ཏེ་ ལོ་ བཅུ་གསུམ་པ་དང་ བཅོ་ལྔ་པ་ཨིན།')],
 [('༡༦༣༠ ལེགས་གྲུབ་ - ལོ་ གཅིག་ དེ་ཅིག (ཆོས་འབྱུང་ ལྟར་ ༡༦༣༡ ལུ་ གྲུབ་པ་ - ལོ་ གཉིས་ དེ་ཅིག་ ཡང་ འགྲིག)','༡༦༣༡ ལེགས་གྲུབ་ - ལོ་ གཉིས་ དེ་ཅིག'),('༡༦༣༠ དགུང་ལོ་ ༣༧ (ཆོས་འབྱུང་ ལྟར་ ༡༦༣༡ དགུང་ལོ་ ༣༨)','༡༦༣༡ དགུང་ལོ་ ༣༨')],
 'Completion year settled by the founder: 1631 (about two years, age 38). A lopen should still read the answer once.','Founder: Simtokha finished in 1631'),
}
C=csv.writer(open('/home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dz_written_check/changes_2026-12-23.csv','a'))
for i,(ae,ke,fl,why) in E.items():
    r=run(f"select id,model_answer a,key_points k,flagged,flag_note from questions where id::text like '{i}%'")[0]
    a=r['a']; k=json.dumps(r['k'],ensure_ascii=False)
    for x,y in ae:
        if ae is not CB: assert x in a,(i,x)
        a=a.replace(x,y)
    for x,y in ke:
        if ke is not CB: assert x in k,(i,x)
        k=k.replace(x,y)
    if ae is CB: assert 'ཀླད་ཀོར' not in a+k and a.count('བར་གནས')==2
    f='' if fl=='keep' else ', flagged=false, flag_note=null' if fl is None else ', flagged=true, flag_note='+q(fl)
    g=run(f"update questions set model_answer={q(a)}, key_points={q(k)}::jsonb{f}, ai_review=coalesce(ai_review,'{{}}'::jsonb)||jsonb_build_object('founder_answer',{q('2026-12-23 '+why)}), updated_at=now() where id='{r['id']}' and model_answer={q(r['a'])} returning status::text,flagged")
    print(i,g); C.writerow([r['id'],'founder','change','high',why,'founder, 23 Dec 2026',fl or ''])
