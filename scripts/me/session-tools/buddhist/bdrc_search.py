#!/usr/bin/env python3
# BDRC search: bdrc_search.py "<wylie title>" ... (needs autocomplete.bdrc.io allowed). Prints instance id, title, etext access/quality.
import json,subprocess,sys
def search(q,n=12):
    body='{}\n'+json.dumps({"query":{"bool":{"must":[{"multi_match":{"query":q,"fields":["prefLabel_bo_x_ewts^3","altLabel_bo_x_ewts","prefLabel_en","comment"]}}],"filter":[{"term":{"join_field":"instance"}}]}},"size":n})+'\n'
    r=subprocess.run(['curl','-s','-m','60','-X','POST','https://autocomplete.bdrc.io/msearch','-H','Content-Type: application/x-ndjson','--data-binary','@-'],input=body,capture_output=True,text=True).stdout
    return json.loads(r)['responses'][0]['hits']['hits']
if __name__=='__main__':
    for q in sys.argv[1:]:
        print('###',q)
        for h in search(q):
            s=h['_source']
            lab=(s.get('prefLabel_bo_x_ewts') or s.get('prefLabel_en') or ['?'])[0]
            et={k:v for k,v in s.items() if 'etext' in k.lower() or 'ocr' in k.lower()}
            print(h['_id'].split('_')[0], '|', lab[:80], '|', et, '|', s.get('publisherDate',s.get('publicationDate','')))
