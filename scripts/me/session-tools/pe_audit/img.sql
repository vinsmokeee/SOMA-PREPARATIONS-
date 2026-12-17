update questions set image_url=null, version=version+1 where id='5272727b-a4b0-4bda-81e0-a4dcfe6dc3cb' and image_url='/papers/soma/b29-nc.png' returning id, left(stem,90) s;
