CREATE INDEX idx_public_posts_order ON posts(board,display_order,id) WHERE deleted_at IS NULL AND approval_status='approved' AND visibility='public';
CREATE INDEX idx_consultation_recent ON form_submissions(form_id,created_at DESC,id,status);
UPDATE site_settings SET setting_value='["dashboard","users","posts","media","settings","modules","audit","forms"]' WHERE setting_key='enabled_modules';
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('info','기본 정보','첫 번째 글의 제목은 교회 이름이며, 전화번호와 주소, 안내가 홈페이지 전체에 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('info-phone','info','phone','전화번호','text',1,'[]','','02-000-0000',0,unixepoch()*1000,unixepoch()*1000),
 ('info-address','info','address','주소','text',1,'[]','','',1,unixepoch()*1000,unixepoch()*1000),
 ('info-pastor','info','pastor','담임목사','text',0,'[]','','',2,unixepoch()*1000,unixepoch()*1000),
 ('info-order','info','order','소속 교단','text',0,'[]','','',3,unixepoch()*1000,unixepoch()*1000),
 ('info-notice','info','notice','오시는 길 안내','textarea',0,'[]','한 줄에 하나씩 적습니다.','',4,unixepoch()*1000,unixepoch()*1000),
 ('info-business','info','business','사업자 정보','text',0,'[]','','사업자등록번호 000-00-00000',5,unixepoch()*1000,unixepoch()*1000);
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) VALUES
 ('info','info-1','조립교회','','<p>조립교회</p>',0,'published',1,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,field_id,value_text) AS (VALUES
 ('info-1','info-phone','02-000-0000'),
 ('info-1','info-address','서울특별시 성북구 조립길 40'),
 ('info-1','info-pastor','한은석'),
 ('info-1','info-order','대한예수교장로회'),
 ('info-1','info-notice','지하철역 2번 출구에서 걸어서 7분입니다
주일에는 맞은편 초등학교 운동장에 주차할 수 있습니다
휠체어는 동쪽 문으로 들어오시면 계단이 없습니다'),
 ('info-1','info-business','고유번호 000-00-00000'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='info' AND p.slug=v.slug;
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('worship','예배 시간','글 하나가 예배 하나입니다. 시각에 맞춰 첫 화면의 해가 움직입니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('worship-day','worship','day','요일','text',1,'[]','','주일',0,unixepoch()*1000,unixepoch()*1000),
 ('worship-time','worship','time','시각','text',1,'[]','','11:00',1,unixepoch()*1000,unixepoch()*1000),
 ('worship-place','worship','place','장소','text',0,'[]','','본당',2,unixepoch()*1000,unixepoch()*1000);
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) VALUES
 ('worship','worship-1','새벽기도회','하루를 여는 짧은 기도 시간입니다. 30분 안에 마칩니다.','<p>하루를 여는 짧은 기도 시간입니다. 30분 안에 마칩니다.</p>',0,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('worship','worship-2','1부 예배','오르간과 함께 조용히 드리는 예배입니다.','<p>오르간과 함께 조용히 드리는 예배입니다.</p>',1,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('worship','worship-3','2부 예배','온 가족이 함께 드립니다. 유아실에서도 예배를 볼 수 있습니다.','<p>온 가족이 함께 드립니다. 유아실에서도 예배를 볼 수 있습니다.</p>',2,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('worship','worship-4','청년 예배','밴드 찬양으로 시작합니다. 끝나고 함께 저녁을 먹습니다.','<p>밴드 찬양으로 시작합니다. 끝나고 함께 저녁을 먹습니다.</p>',3,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('worship','worship-5','수요 예배','성경 한 권을 한 장씩 이어 읽습니다.','<p>성경 한 권을 한 장씩 이어 읽습니다.</p>',4,'published',1,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,field_id,value_text) AS (VALUES
 ('worship-1','worship-day','월~토'),
 ('worship-1','worship-time','05:30'),
 ('worship-1','worship-place','본당'),
 ('worship-2','worship-day','주일'),
 ('worship-2','worship-time','08:00'),
 ('worship-2','worship-place','본당'),
 ('worship-3','worship-day','주일'),
 ('worship-3','worship-time','11:00'),
 ('worship-3','worship-place','본당'),
 ('worship-4','worship-day','주일'),
 ('worship-4','worship-time','14:30'),
 ('worship-4','worship-place','지하 1층'),
 ('worship-5','worship-day','수요일'),
 ('worship-5','worship-time','19:30'),
 ('worship-5','worship-place','본당'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='worship' AND p.slug=v.slug;
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('first','처음 오시는 날','제목과 요약이 순서대로 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) VALUES
 ('first','first-1','그냥 오셔도 됩니다','옷차림은 편하게 오세요. 성경과 찬송가는 자리에 놓여 있습니다.','<p>옷차림은 편하게 오세요. 성경과 찬송가는 자리에 놓여 있습니다.</p>',0,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('first','first-2','문 앞에서 인사드립니다','초록 이름표를 단 분께 처음 왔다고 말씀해 주시면 자리까지 안내해 드립니다.','<p>초록 이름표를 단 분께 처음 왔다고 말씀해 주시면 자리까지 안내해 드립니다.</p>',1,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('first','first-3','헌금은 하지 않으셔도 됩니다','헌금 순서에는 그대로 앉아 계시면 됩니다.','<p>헌금 순서에는 그대로 앉아 계시면 됩니다.</p>',2,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('first','first-4','차 한잔하고 가세요','예배가 끝나면 1층에 따뜻한 차를 준비합니다. 바로 가셔도 괜찮습니다.','<p>예배가 끝나면 1층에 따뜻한 차를 준비합니다. 바로 가셔도 괜찮습니다.</p>',3,'published',1,unixepoch()*1000,unixepoch()*1000);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('sermons','설교','최근 설교를 순서대로 표시합니다. 영상 주소를 넣으면 제목을 눌러 볼 수 있습니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('sermons-date','sermons','date','날짜','text',1,'[]','','2026.12.27',0,unixepoch()*1000,unixepoch()*1000),
 ('sermons-verse','sermons','verse','본문','text',1,'[]','','누가복음 2장',1,unixepoch()*1000,unixepoch()*1000),
 ('sermons-speaker','sermons','speaker','설교자','text',0,'[]','','한은석 목사',2,unixepoch()*1000,unixepoch()*1000),
 ('sermons-link','sermons','link','영상 주소','text',0,'[]','','https://',3,unixepoch()*1000,unixepoch()*1000);
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) VALUES
 ('sermons','sermons-1','한 해의 끝에서','미처 하지 못한 일보다 함께 지나온 날을 먼저 세어 봅니다.','<p>미처 하지 못한 일보다 함께 지나온 날을 먼저 세어 봅니다.</p>',0,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('sermons','sermons-2','낮은 곳에 오신 분','가장 좋은 자리가 아니라 빈자리에서 시작된 이야기입니다.','<p>가장 좋은 자리가 아니라 빈자리에서 시작된 이야기입니다.</p>',1,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('sermons','sermons-3','기다림을 배우다','기다리는 동안 우리가 무엇을 할 수 있는지 살펴봅니다.','<p>기다리는 동안 우리가 무엇을 할 수 있는지 살펴봅니다.</p>',2,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('sermons','sermons-4','식탁을 넓히는 일','누구와 함께 밥을 먹는지가 우리를 바꿉니다.','<p>누구와 함께 밥을 먹는지가 우리를 바꿉니다.</p>',3,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('sermons','sermons-5','잃어버린 하나','아흔아홉을 두고 길을 나선 사람의 마음을 읽습니다.','<p>아흔아홉을 두고 길을 나선 사람의 마음을 읽습니다.</p>',4,'published',1,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,field_id,value_text) AS (VALUES
 ('sermons-1','sermons-date','2026.12.27'),
 ('sermons-1','sermons-verse','시편 90편'),
 ('sermons-1','sermons-speaker','한은석 목사'),
 ('sermons-2','sermons-date','2026.12.20'),
 ('sermons-2','sermons-verse','누가복음 2장'),
 ('sermons-2','sermons-speaker','한은석 목사'),
 ('sermons-3','sermons-date','2026.12.13'),
 ('sermons-3','sermons-verse','이사야 40장'),
 ('sermons-3','sermons-speaker','한은석 목사'),
 ('sermons-4','sermons-date','2026.12.06'),
 ('sermons-4','sermons-verse','누가복음 14장'),
 ('sermons-4','sermons-speaker','정하은 목사'),
 ('sermons-5','sermons-date','2026.11.29'),
 ('sermons-5','sermons-verse','누가복음 15장'),
 ('sermons-5','sermons-speaker','한은석 목사'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='sermons' AND p.slug=v.slug;
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('groups','부서와 모임','제목은 모임 이름, 요약은 소개이며 모이는 때와 장소가 함께 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('groups-when','groups','when','모이는 때','text',1,'[]','','주일 11:00',0,unixepoch()*1000,unixepoch()*1000),
 ('groups-who','groups','who','누가','text',0,'[]','','초등학생',1,unixepoch()*1000,unixepoch()*1000);
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) VALUES
 ('groups','groups-1','아이들 예배','이야기와 만들기로 배웁니다. 부모님이 예배드리는 동안 선생님이 함께합니다.','<p>이야기와 만들기로 배웁니다. 부모님이 예배드리는 동안 선생님이 함께합니다.</p>',0,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('groups','groups-2','청소년부','시험 기간에는 공부방을 엽니다.','<p>시험 기간에는 공부방을 엽니다.</p>',1,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('groups','groups-3','청년부','한 달에 한 번 동네 어르신 댁에 반찬을 나눕니다.','<p>한 달에 한 번 동네 어르신 댁에 반찬을 나눕니다.</p>',2,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('groups','groups-4','찬양대','악보를 못 읽어도 됩니다. 옆자리에서 불러 드립니다.','<p>악보를 못 읽어도 됩니다. 옆자리에서 불러 드립니다.</p>',3,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('groups','groups-5','동네 밥상','교회에 다니지 않아도 누구나 와서 점심을 드실 수 있습니다.','<p>교회에 다니지 않아도 누구나 와서 점심을 드실 수 있습니다.</p>',4,'published',1,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,field_id,value_text) AS (VALUES
 ('groups-1','groups-when','주일 11:00, 2층'),
 ('groups-1','groups-who','5세~초등학생'),
 ('groups-2','groups-when','주일 09:30, 3층'),
 ('groups-2','groups-who','중고등학생'),
 ('groups-3','groups-when','주일 14:30, 지하 1층'),
 ('groups-3','groups-who','20~30대'),
 ('groups-4','groups-when','목요일 20:00, 본당'),
 ('groups-4','groups-who','누구나'),
 ('groups-5','groups-when','화요일 12:00, 1층'),
 ('groups-5','groups-who','동네 이웃'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='groups' AND p.slug=v.slug;
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('news','교회 소식','제목과 요약, 날짜가 순서대로 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('news-date','news','date','날짜','text',1,'[]','','2027.01.03',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) VALUES
 ('news','news-1','송구영신 예배','31일 밤 11시, 본당에서 한 해를 마무리합니다.','<p>31일 밤 11시, 본당에서 한 해를 마무리합니다.</p>',0,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('news','news-2','새해 첫 주 떡국 나눔','2부 예배 뒤 1층에서 함께 먹습니다.','<p>2부 예배 뒤 1층에서 함께 먹습니다.</p>',1,'published',1,unixepoch()*1000,unixepoch()*1000),
 ('news','news-3','겨울 이불 나눔','쓰지 않는 이불을 깨끗이 빨아 가져와 주세요.','<p>쓰지 않는 이불을 깨끗이 빨아 가져와 주세요.</p>',2,'published',1,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,field_id,value_text) AS (VALUES
 ('news-1','news-date','2026.12.31'),
 ('news-2','news-date','2027.01.03'),
 ('news-3','news-date','2027.01.10'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='news' AND p.slug=v.slug;
INSERT INTO forms(id,slug,title,description,kind,fields_json,consent_text,enabled,created_at,updated_at) VALUES('consultation','consultation','첫 방문 신청','오시기 전에 전화드려 자리와 아이 돌봄을 준비합니다. 신청 없이 오셔도 괜찮습니다.','consultation','[{"key":"worship","label":"어느 예배에 오시나요","type":"select","required":true,"options":["1부 예배","2부 예배","청년 예배","수요 예배","아직 모르겠어요"]},{"key":"with","label":"누구와 오시나요","type":"select","required":true,"options":["혼자","둘이서","아이와 함께","부모님과 함께"]},{"key":"help","label":"도움이 필요하신가요","type":"select","required":false,"options":["아이 돌봄","휠체어 자리","차편 안내"]},{"key":"name","label":"이름","type":"text","required":true},{"key":"phone","label":"전화번호","type":"tel","required":true},{"key":"message","label":"미리 전하고 싶은 말","type":"textarea","required":false}]','이름과 전화번호, 신청 내용을 방문 안내에 사용하는 데 동의합니다.',1,unixepoch()*1000,unixepoch()*1000);
