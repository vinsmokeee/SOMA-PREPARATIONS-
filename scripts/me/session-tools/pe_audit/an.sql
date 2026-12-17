update questions set stem=regexp_replace(stem,'name of an?:\s*$','name of a(n):'), version=version+1
where stage='PE' and origin<>'historical_official' and stem ~ 'name of an?:\s*$'
 and id in ('16f7813a-5c4f-403a-ba1e-f7331c6b742d','1b0009bf-1656-4d1f-a8ec-b1b0a8b55c5b','23321762-3261-438c-8794-ba53a7815615','32e97849-c90f-4c9a-836c-84b1af1a6133','3c4ba56f-7680-4dde-bb75-a3fbccb17dd5','3fcf4cc1-a786-4312-bc4f-9846624adfe3','45c0372d-0206-4da1-b003-00cdb2f46f73','937af254-4f7f-412a-8340-bbc9c1f634fd','fa9e0174-fc2a-43b8-970c-47bdd07c2c1c')
returning id, origin, right(stem,25) s;
