-- 소개, 예배 안내, 교회학교, 주보, 헌금 안내에 쓰는 게시판을 더한다. 글은 관리자가 아직 없는 새 홈페이지에만 넣는다.
CREATE INDEX idx_public_posts_recent ON posts(board,display_order,id DESC) WHERE deleted_at IS NULL AND approval_status='approved' AND visibility='public';
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('info-office','info','office','사무실 시간','text',0,'[]','전화번호 옆에 표시됩니다.','화–토 10:00–17:00',6,unixepoch()*1000,unixepoch()*1000),
 ('info-youtube','info','youtube','유튜브 주소','text',0,'[]','주소를 넣으면 홈페이지 맨 아래에 표시됩니다.','https://',7,unixepoch()*1000,unixepoch()*1000),
 ('info-instagram','info','instagram','인스타그램 주소','text',0,'[]','','https://',8,unixepoch()*1000,unixepoch()*1000),
 ('info-kakao','info','kakao','카카오톡 채널 주소','text',0,'[]','','https://',9,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,field_id,value_text) AS (VALUES
 ('info-1','info-office','사무실 화–토 10:00–17:00'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='info' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('sermons-questions','sermons','questions','함께 나눌 질문','textarea',0,'[]','한 줄에 하나씩 적습니다. 설교 글 아래에 표시됩니다.','',4,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('news-time','news','time','시각','text',0,'[]','','오전 7시',1,unixepoch()*1000,unixepoch()*1000),
 ('news-place','news','place','장소','text',0,'[]','','교회 바닷가',2,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,body) AS (VALUES
 ('sermons-1','<p>미처 하지 못한 일보다 함께 지나온 날을 먼저 세어 봅니다.</p><p>시편의 기도는 우리에게 날을 세는 지혜를 구하라고 합니다. 달력의 마지막 장에 올해 내 곁을 지켜 준 이들의 이름을 적어 보십시오.</p>'),
 ('sermons-2','<p>가장 좋은 자리가 아니라 빈자리에서 시작된 이야기입니다.</p><p>목자들은 들판에서 소식을 듣고 구유 곁으로 모였습니다. 오늘 우리가 찾아갈 사람은 성탄의 기쁨을 혼자 기다리는 이웃입니다.</p>'),
 ('sermons-3','<p>기다리는 동안 우리가 무엇을 할 수 있는지 살펴봅니다.</p><p>지친 이들이 새 힘을 얻기까지 옆자리를 지키는 사람도 필요합니다. 이번 주에는 답을 재촉하지 않고 곁에서 기다려 봅시다.</p>'),
 ('sermons-4','<p>누구와 함께 밥을 먹는지가 우리를 바꿉니다.</p><p>예수님은 되갚을 길이 없는 사람을 식탁으로 초대하셨습니다. 화요일 동네 밥상에서 낯선 분 옆에 앉아 이름을 물어보세요.</p>'),
 ('sermons-5','<p>아흔아홉을 두고 길을 나선 사람의 마음을 읽습니다.</p><p>잃은 양을 찾은 목자는 이웃을 불러 기쁨을 나눴습니다. 한동안 보지 못한 사람에게 어떻게 지내는지 먼저 물어봅시다.</p>'))
UPDATE posts SET body=(SELECT v.body FROM v WHERE v.slug=posts.slug),updated_at=unixepoch()*1000 WHERE board='sermons' AND slug IN (SELECT slug FROM v) AND body='<p>'||excerpt||'</p>' AND NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('sermons-1','sermons-questions','달력의 마지막 장에 올해 내 곁을 지켜 준 이들의 이름을 적어 보십시오.
이번 주에 누구와 이 말씀을 나누고 싶나요?'),
 ('sermons-2','sermons-questions','오늘 우리가 찾아갈 사람은 성탄의 기쁨을 혼자 기다리는 이웃입니다.
이번 주에 누구와 이 말씀을 나누고 싶나요?'),
 ('sermons-3','sermons-questions','이번 주에는 답을 재촉하지 않고 곁에서 기다려 봅시다.
이번 주에 누구와 이 말씀을 나누고 싶나요?'),
 ('sermons-4','sermons-questions','화요일 동네 밥상에서 낯선 분 옆에 앉아 이름을 물어보세요.
이번 주에 누구와 이 말씀을 나누고 싶나요?'),
 ('sermons-5','sermons-questions','한동안 보지 못한 사람에게 어떻게 지내는지 먼저 물어봅시다.
이번 주에 누구와 이 말씀을 나누고 싶나요?'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='sermons' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('sermons-6','돌아온 한 사람','아홉은 집으로 갔고 한 사람은 되돌아왔습니다.','<p>열 사람이 모두 나았습니다. 아홉 사람도 잘못한 것은 없습니다. 시킨 대로 제사장에게 갔고, 어서 가족에게 돌아가고 싶었을 것입니다.</p><p>한 사람만 길을 되돌렸습니다. 감사는 가던 길을 멈추는 일입니다. 그래서 바쁜 사람에게 어렵습니다.</p><p>오늘 집에 가시기 전에 한 사람에게 고맙다고 말해 보십시오. 이유를 한 가지 붙이면 더 좋습니다.</p>',5),
 ('sermons-7','겨자씨만 한 것','작다는 말을 듣는 동안에도 씨앗은 자랍니다.','<p>겨자씨는 손바닥에 올려도 잘 보이지 않습니다. 하나님 나라를 설명하는 데 어울리는 물건이 아니었습니다.</p><p>아이들이 심은 씨앗에도 며칠 동안은 아무 변화가 없었습니다.</p><p>크기를 재는 일보다 물을 주는 일에 마음을 써 보십시오. 새가 깃드는 것은 나중의 일입니다.</p>',6),
 ('sermons-8','짐을 나누어 지는 법','들어 주려면 먼저 상대의 걸음에 맞춰야 합니다.','<p>긴 책상을 둘이 옮겨 보면 압니다. 힘이 센 사람이 빨리 걸으면 뒤에 선 사람이 다칩니다.</p><p>바울은 서로 짐을 지라고 했습니다. 대신 지라고 하지 않았습니다. 함께 지는 일에는 속도를 맞추는 시간이 필요합니다.</p><p>이번 주 소모임에서는 조언을 잠시 미루고, 한 사람의 이야기를 끝까지 들어 보면 좋겠습니다.</p>',7),
 ('sermons-9','밤에 찾아온 손님','부끄러운 질문을 들고 와도 문은 열려 있었습니다.','<p>니고데모는 존경받는 선생이었습니다. 그래서 밤에 왔습니다. 모른다는 사실을 들키고 싶지 않았을 것입니다.</p><p>예수님은 왜 낮에 오지 않았느냐고 묻지 않으셨습니다. 그 밤의 대화에서 가장 널리 알려진 성경 구절이 나왔습니다.</p><p>믿음에 관해 묻고 싶은 것이 있다면 언제든 찾아오십시오. 예배 뒤에 함께 이야기하겠습니다.</p>',8),
 ('sermons-10','포도원의 저녁 다섯 시','늦게 온 사람도 하루치 품삯을 받았습니다.','<p>저녁 다섯 시까지 장터에 서 있던 사람들이 있었습니다. 왜 종일 놀고 있느냐는 물음에, 아무도 써 주지 않았다고 대답했습니다.</p><p>주인은 그들에게도 한 가족이 하루를 먹을 돈을 주었습니다. 일한 시간이 아니라 살아야 할 하루를 보았기 때문입니다.</p><p>늦게 믿은 사람, 오래 쉬었다 돌아온 사람에게 이 이야기를 전하고 싶습니다. 아직 해가 지지 않았습니다.</p>',9))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'sermons',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('sermons-6','sermons-date','2026.11.22'),
 ('sermons-6','sermons-verse','누가복음 17장'),
 ('sermons-6','sermons-speaker','한은석 목사'),
 ('sermons-6','sermons-questions','올해 고맙다는 말을 아직 전하지 못한 사람이 있나요?
감사를 말로 꺼내기 어려운 까닭은 무엇일까요?'),
 ('sermons-7','sermons-date','2026.11.15'),
 ('sermons-7','sermons-verse','마태복음 13장'),
 ('sermons-7','sermons-speaker','한은석 목사'),
 ('sermons-7','sermons-questions','작아서 그만두고 싶었던 일이 있나요?
꾸준히 이어 온 작은 습관을 나눠 주세요.'),
 ('sermons-8','sermons-date','2026.11.08'),
 ('sermons-8','sermons-verse','갈라디아서 6장'),
 ('sermons-8','sermons-speaker','이하늘 전도사'),
 ('sermons-8','sermons-questions','도움을 받는 일이 어려웠던 적이 있나요?
지금 누군가 함께 들어 주면 좋겠다고 느끼는 짐은 무엇인가요?'),
 ('sermons-9','sermons-date','2026.11.01'),
 ('sermons-9','sermons-verse','요한복음 3장'),
 ('sermons-9','sermons-speaker','한은석 목사'),
 ('sermons-9','sermons-questions','사람들 앞에서 꺼내기 어려운 질문이 있나요?
질문을 편하게 받아 준 사람을 떠올려 보세요.'),
 ('sermons-10','sermons-date','2026.10.25'),
 ('sermons-10','sermons-verse','마태복음 20장'),
 ('sermons-10','sermons-speaker','이하늘 전도사'),
 ('sermons-10','sermons-questions','나는 아침에 온 일꾼과 저녁에 온 일꾼 가운데 누구에게 마음이 가나요?
늦었다고 생각해서 망설이는 일이 있나요?'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='sermons' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,body) AS (VALUES
 ('news-1','<p>31일 밤 11시, 본당에서 한 해를 마무리합니다.</p><p>오후 10시 30분부터 문을 엽니다. 한 해를 돌아보며 감사 기도 제목을 적고 자정에는 함께 축복하며 인사합니다.</p>'),
 ('news-2','<p>2부 예배 뒤 1층에서 함께 먹습니다.</p><p>정오부터 1층 식당에서 배식합니다. 그릇 정리를 도우실 분은 식사 뒤 주방으로 와 주세요.</p>'),
 ('news-3','<p>쓰지 않는 이불을 깨끗이 빨아 가져와 주세요.</p><p>1월 10일까지 1층 안내대에서 받습니다. 모은 이불은 동네 복지관을 통해 독거 어르신 댁으로 전합니다.</p>'))
UPDATE posts SET body=(SELECT v.body FROM v WHERE v.slug=posts.slug),updated_at=unixepoch()*1000 WHERE board='news' AND slug IN (SELECT slug FROM v) AND body='<p>'||excerpt||'</p>' AND NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('greeting','인사말과 약속','인사말과 약속 화면에 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('greeting-1','빛이 드는 자리에 앉으세요','주일 아침, 문을 열면 색유리 창을 지난 빛이 긴 의자 위에 내려앉습니다. 매주 같은 자리에 앉아도 조금씩 다른 색을 만납니다.','<p>주일 아침, 문을 열면 색유리 창을 지난 빛이 긴 의자 위에 내려앉습니다. 매주 같은 자리에 앉아도 조금씩 다른 색을 만납니다.</p><p>누구에게나 낯선 예배당에 들어서던 날이 있습니다. 주보가 필요하면 입구에서 받아 가세요. 예배가 끝나면 아래층에서 차를 나누며 뵙겠습니다.</p>',0),
 ('greeting-2','함께 식사합니다','혼자 온 분에게 먼저 자리를 권합니다.','<p>혼자 온 분에게 먼저 자리를 권합니다.</p>',1),
 ('greeting-3','아이들의 질문을 듣습니다','교회학교에서는 아이들이 직접 묻고 답을 찾아봅니다.','<p>교회학교에서는 아이들이 직접 묻고 답을 찾아봅니다.</p>',2),
 ('greeting-4','이웃을 찾아갑니다','거동이 어려운 이웃에게 반찬을 전하고 안부를 묻습니다.','<p>거동이 어려운 이웃에게 반찬을 전하고 안부를 묻습니다.</p>',3))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'greeting',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('history','걸어온 길','걸어온 길 화면에 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('history-year','history','year','연도','text',0,'[]','','',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('history-1','골목의 작은 교회','성북구 상가에서 예배를 시작했습니다.','<p>성북구 상가에서 예배를 시작했습니다.</p>',0),
 ('history-2','색유리 창을 달다','조립길에 새 예배당을 지었습니다.','<p>조립길에 새 예배당을 지었습니다.</p>',1),
 ('history-3','동네 밥상','이웃과 함께하는 화요일 식탁을 열었습니다.','<p>이웃과 함께하는 화요일 식탁을 열었습니다.</p>',2))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'history',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('history-1','history-year','1998'),
 ('history-2','history-year','2012'),
 ('history-3','history-year','2021'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='history' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('people','섬기는 사람들','섬기는 사람들 화면에 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('people-role','people','role','직분','text',0,'[]','','',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('people-1','한은석','주일 설교와 심방을 맡습니다.','<p>주일 설교와 심방을 맡습니다.</p>',0),
 ('people-2','이하늘','교회학교와 새가족을 돌봅니다.','<p>교회학교와 새가족을 돌봅니다.</p>',1),
 ('people-3','한가람','찬양대와 예배 안내를 맡습니다.','<p>찬양대와 예배 안내를 맡습니다.</p>',2))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'people',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('people-1','people-role','담임목사'),
 ('people-2','people-role','전도사'),
 ('people-3','people-role','집사'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='people' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('places','공간 안내','공간 안내 화면에 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('places-floor','places','floor','위치','text',0,'[]','','',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('places-1','청소년부실','공부방과 모임방이 있습니다.','<p>공부방과 모임방이 있습니다.</p>',0),
 ('places-2','본당과 교실','아이들 예배는 본당 옆 교실에서 드립니다.','<p>아이들 예배는 본당 옆 교실에서 드립니다.</p>',1),
 ('places-3','식당','동네 밥상과 새가족 모임이 열립니다.','<p>동네 밥상과 새가족 모임이 열립니다.</p>',2),
 ('places-4','청년부실','주일 오후에 청년 예배를 드립니다.','<p>주일 오후에 청년 예배를 드립니다.</p>',3))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'places',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('places-1','places-floor','3층'),
 ('places-2','places-floor','2층'),
 ('places-3','places-floor','1층'),
 ('places-4','places-floor','지하 1층'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='places' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('order','예배 순서','제목은 순서 이름, 요약은 설명입니다. 걸리는 시간만큼 길게 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('order-minutes','order','minutes','걸리는 시간(분)','text',1,'[]','숫자만 적습니다.','10',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('order-1','찬양','일어서도 앉아 있어도 괜찮습니다. 가사는 화면에 나옵니다.','<p>일어서도 앉아 있어도 괜찮습니다. 가사는 화면에 나옵니다.</p>',0),
 ('order-2','기도와 성경 읽기','성경 구절도 화면에 함께 나옵니다.','<p>성경 구절도 화면에 함께 나옵니다.</p>',1),
 ('order-3','말씀','성경 한 대목을 삼십 분 동안 풀어 전합니다.','<p>성경 한 대목을 삼십 분 동안 풀어 전합니다.</p>',2),
 ('order-4','축복과 인사','옆자리 분과 가볍게 인사하고 마칩니다.','<p>옆자리 분과 가볍게 인사하고 마칩니다.</p>',3))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'order',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('order-1','order-minutes','15'),
 ('order-2','order-minutes','10'),
 ('order-3','order-minutes','30'),
 ('order-4','order-minutes','5'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='order' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('faq','자주 묻는 질문','제목은 질문, 요약은 답입니다. 새가족 안내와 교회학교 화면에 나누어 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('faq-group','faq','group','보이는 곳','select',1,'["새가족","아이와 부모"]','','',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('faq-1','무엇을 입고 가면 되나요?','평소 옷차림이면 됩니다. 운동복으로 오시는 분도 많습니다.','<p>평소 옷차림이면 됩니다. 운동복으로 오시는 분도 많습니다.</p>',0),
 ('faq-2','예배 시간에 늦어도 되나요?','네. 뒷문으로 들어오시면 안내하는 분이 빈자리를 알려 드립니다.','<p>네. 뒷문으로 들어오시면 안내하는 분이 빈자리를 알려 드립니다.</p>',1),
 ('faq-3','헌금을 꼭 해야 하나요?','아니요. 새로 오신 분은 헌금 시간에 그대로 앉아 계시면 됩니다.','<p>아니요. 새로 오신 분은 헌금 시간에 그대로 앉아 계시면 됩니다.</p>',2),
 ('faq-4','앞에 나가서 소개하나요?','일으켜 세우거나 소개하지 않습니다. 편한 자리에 앉으세요.','<p>일으켜 세우거나 소개하지 않습니다. 편한 자리에 앉으세요.</p>',3),
 ('faq-5','다른 교회에 다니는데 가 봐도 되나요?','물론입니다. 등록을 권하지 않으니 편하게 다녀가세요.','<p>물론입니다. 등록을 권하지 않으니 편하게 다녀가세요.</p>',4),
 ('faq-6','주차할 수 있나요?','오시는 길 안내를 확인해 주세요.','<p>오시는 길 안내를 확인해 주세요.</p>',5),
 ('faq-7','아이와 같은 자리에서 예배해도 되나요?','네. 아이가 소리를 내도 괜찮습니다. 필요하면 안내 담당자가 출입문 가까운 자리로 안내해 드립니다.','<p>네. 아이가 소리를 내도 괜찮습니다. 필요하면 안내 담당자가 출입문 가까운 자리로 안내해 드립니다.</p>',6),
 ('faq-8','교사는 어떤 분들인가요?','모든 교사는 성범죄 경력 조회를 마치고 해마다 아동 안전 교육을 받습니다. 교실마다 두 명 이상이 함께합니다.','<p>모든 교사는 성범죄 경력 조회를 마치고 해마다 아동 안전 교육을 받습니다. 교실마다 두 명 이상이 함께합니다.</p>',7),
 ('faq-9','아이를 데려가는 방법이 궁금해요','맡기실 때 번호표를 드리고, 같은 번호표를 가진 보호자에게만 아이를 보냅니다.','<p>맡기실 때 번호표를 드리고, 같은 번호표를 가진 보호자에게만 아이를 보냅니다.</p>',8),
 ('faq-10','알레르기가 있어요','간식 전에 확인할 수 있도록 맡기실 때 말씀해 주세요. 이름표에 표시해 둡니다.','<p>간식 전에 확인할 수 있도록 맡기실 때 말씀해 주세요. 이름표에 표시해 둡니다.</p>',9))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'faq',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('faq-1','faq-group','새가족'),
 ('faq-2','faq-group','새가족'),
 ('faq-3','faq-group','새가족'),
 ('faq-4','faq-group','새가족'),
 ('faq-5','faq-group','새가족'),
 ('faq-6','faq-group','새가족'),
 ('faq-7','faq-group','아이와 부모'),
 ('faq-8','faq-group','아이와 부모'),
 ('faq-9','faq-group','아이와 부모'),
 ('faq-10','faq-group','아이와 부모'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='faq' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('school','교회학교','교회학교 화면에 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('school-age','school','age','대상','text',0,'[]','','',0,unixepoch()*1000,unixepoch()*1000),
 ('school-time','school','time','시간','text',0,'[]','','',1,unixepoch()*1000,unixepoch()*1000),
 ('school-place','school','place','장소','text',0,'[]','','',2,unixepoch()*1000,unixepoch()*1000),
 ('school-teacher','school','teacher','담당','text',0,'[]','','',3,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('school-1','아이들 예배','이야기와 만들기로 배웁니다.','<p>이야기와 만들기로 배웁니다.</p>',0),
 ('school-2','청소년부','예배 후에 학년별로 모입니다.','<p>예배 후에 학년별로 모입니다.</p>',1),
 ('school-3','청년부','예배 후에 함께 식사합니다.','<p>예배 후에 함께 식사합니다.</p>',2))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'school',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('school-1','school-age','5세~초등학생'),
 ('school-1','school-time','주일 11:00'),
 ('school-1','school-place','2층 교실'),
 ('school-1','school-teacher','이하늘 전도사'),
 ('school-2','school-age','중고등학생'),
 ('school-2','school-time','주일 09:30'),
 ('school-2','school-place','3층'),
 ('school-2','school-teacher','이하늘 전도사'),
 ('school-3','school-age','20~30대'),
 ('school-3','school-time','주일 14:30'),
 ('school-3','school-place','지하 1층'),
 ('school-3','school-teacher','이하늘 전도사'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='school' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('serve','봉사','봉사 화면에 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('serve-when','serve','when','시간','text',0,'[]','','',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('serve-1','안내팀','입구에서 주보를 건네고 자리를 안내합니다.','<p>입구에서 주보를 건네고 자리를 안내합니다.</p>',0),
 ('serve-2','식당 봉사','식탁을 차리고 설거지를 합니다.','<p>식탁을 차리고 설거지를 합니다.</p>',1),
 ('serve-3','반찬 나눔','이웃 어르신에게 반찬을 전합니다.','<p>이웃 어르신에게 반찬을 전합니다.</p>',2))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'serve',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('serve-1','serve-when','주일 오전'),
 ('serve-2','serve-when','화요일 정오'),
 ('serve-3','serve-when','매월 둘째 수요일'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='serve' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('bulletins','주보','예배 순서와 알림을 적습니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('bulletins-date','bulletins','date','날짜','text',1,'[]','','',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('bulletins-1','12월 27일 주보','주일 말씀 · 한 해의 끝에서','<h2>예배 순서</h2><ul><li>찬양과 기도</li><li>성경 봉독 · 시편 90편</li><li>말씀 · 한 해의 끝에서 / 한은석 목사</li><li>축도</li></ul><h2>알립니다</h2><ol><li>31일 밤 11시, 본당에서 한 해를 마무리합니다.</li></ol>',0),
 ('bulletins-2','12월 20일 주보','주일 말씀 · 낮은 곳에 오신 분','<h2>예배 순서</h2><ul><li>찬양과 기도</li><li>성경 봉독 · 누가복음 2장</li><li>말씀 · 낮은 곳에 오신 분 / 한은석 목사</li><li>축도</li></ul><h2>알립니다</h2><ol><li>2부 예배 뒤 1층에서 함께 먹습니다.</li></ol>',1),
 ('bulletins-3','12월 13일 주보','주일 말씀 · 기다림을 배우다','<h2>예배 순서</h2><ul><li>찬양과 기도</li><li>성경 봉독 · 이사야 40장</li><li>말씀 · 기다림을 배우다 / 한은석 목사</li><li>축도</li></ul><h2>알립니다</h2><ol><li>쓰지 않는 이불을 깨끗이 빨아 가져와 주세요.</li></ol>',2),
 ('bulletins-4','12월 06일 주보','주일 말씀 · 식탁을 넓히는 일','<h2>예배 순서</h2><ul><li>찬양과 기도</li><li>성경 봉독 · 누가복음 14장</li><li>말씀 · 식탁을 넓히는 일 / 한은석 목사</li><li>축도</li></ul><h2>알립니다</h2><ol><li>쓰지 않는 이불을 깨끗이 빨아 가져와 주세요.</li></ol>',3))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'bulletins',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('bulletins-1','bulletins-date','주일 말씀 · 2026.12.27'),
 ('bulletins-2','bulletins-date','주일 말씀 · 2026.12.20'),
 ('bulletins-3','bulletins-date','주일 말씀 · 2026.12.13'),
 ('bulletins-4','bulletins-date','주일 말씀 · 2026.12.06'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='bulletins' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('giving','헌금 안내','비율을 비워 두면 헌금 방법으로, 비율을 적으면 쓰이는 곳으로 표시됩니다.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('giving-share','giving','share','쓰이는 비율(%)','text',0,'[]','헌금이 쓰이는 곳이면 숫자만 적습니다.','40',0,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('giving-1','계좌로 보내기','조립은행 000-0000-000000
예금주 조립교회
이름 뒤에 헌금 종류를 적어 주세요. 홍길동감사','<p>조립은행 000-0000-000000</p><p>예금주 조립교회</p><p>이름 뒤에 헌금 종류를 적어 주세요. 홍길동감사</p>',0),
 ('giving-2','예배 시간에 드리기','예배실 입구에 봉투와 헌금함이 있습니다. 예배 중에 헌금 바구니를 돌리지 않습니다.','<p>예배실 입구에 봉투와 헌금함이 있습니다. 예배 중에 헌금 바구니를 돌리지 않습니다.</p>',1),
 ('giving-3','기부금 영수증','해마다 1월 10일부터 교회 사무실에서 드립니다. 전화로 신청하시면 국세청 연말정산 간소화 서비스에도 올려 드립니다.','<p>해마다 1월 10일부터 교회 사무실에서 드립니다. 전화로 신청하시면 국세청 연말정산 간소화 서비스에도 올려 드립니다.</p>',2),
 ('giving-4','예배와 교육','예배 준비와 교회학교, 소모임에 씁니다.','<p>예배 준비와 교회학교, 소모임에 씁니다.</p>',3),
 ('giving-5','함께 일하는 사람들','목사와 전도사, 직원의 사례비입니다.','<p>목사와 전도사, 직원의 사례비입니다.</p>',4),
 ('giving-6','공간','월세와 전기, 수도, 수리 비용입니다.','<p>월세와 전기, 수도, 수리 비용입니다.</p>',5),
 ('giving-7','이웃','어르신 도시락과 공부방, 긴급 생활비 지원에 씁니다.','<p>어르신 도시락과 공부방, 긴급 생활비 지원에 씁니다.</p>',6))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'giving',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('giving-4','giving-share','35'),
 ('giving-5','giving-share','35'),
 ('giving-6','giving-share','20'),
 ('giving-7','giving-share','10'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='giving' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
INSERT INTO boards(slug,name,description,default_sort,categories_enabled,created_at,updated_at) VALUES('gallery','사진첩','대표 사진과 날짜를 넣고 본문에 사진과 이야기를 더하세요.','display_asc',0,unixepoch()*1000,unixepoch()*1000);
INSERT INTO board_fields(id,board_slug,field_key,field_label,field_type,required,options_json,description,placeholder,sort_order,created_at,updated_at) VALUES
 ('gallery-date','gallery','date','날짜','text',1,'[]','','',0,unixepoch()*1000,unixepoch()*1000),
 ('gallery-sample','gallery','sample','기본 사진','select',0,'["사용","사용 안 함"]','대표 이미지가 없을 때 기본 글에만 적용됩니다.','',1,unixepoch()*1000,unixepoch()*1000);
WITH v(slug,title,excerpt,body,position) AS (VALUES
 ('gallery-1','성탄 예배를 준비하며','예배 한 시간 전, 빈 의자 사이로 반주 소리가 울렸습니다. 아이들이 부를 찬송을 한 음 낮춰 다시 맞춰 보았습니다.','<p>예배 한 시간 전, 빈 의자 사이로 반주 소리가 울렸습니다. 아이들이 부를 찬송을 한 음 낮춰 다시 맞춰 보았습니다.</p>',0),
 ('gallery-2','토요일 찬양 연습','기타를 배운 지 석 달 된 청년이 반주를 맡았습니다. 마지막 곡은 악보를 내려놓고 다 같이 불렀습니다.','<p>기타를 배운 지 석 달 된 청년이 반주를 맡았습니다. 마지막 곡은 악보를 내려놓고 다 같이 불렀습니다.</p>',1),
 ('gallery-3','색유리 창 너머','오전 예배를 마치고 햇빛이 드는 창가에서 함께 기도했습니다.','<p>오전 예배를 마치고 햇빛이 드는 창가에서 함께 기도했습니다.</p>',2))
INSERT INTO posts(board,slug,title,excerpt,body,display_order,status,published,created_at,updated_at) SELECT 'gallery',slug,title,excerpt,body,position,'published',1,unixepoch()*1000,unixepoch()*1000 FROM v WHERE NOT EXISTS(SELECT 1 FROM users);
WITH v(slug,field_id,value_text) AS (VALUES
 ('gallery-1','gallery-date','2026.12.24'),
 ('gallery-1','gallery-sample','사용'),
 ('gallery-2','gallery-date','2026.11.14'),
 ('gallery-2','gallery-sample','사용'),
 ('gallery-3','gallery-date','2026.10.17'),
 ('gallery-3','gallery-sample','사용'))
INSERT INTO post_field_values(post_id,field_id,value_text,updated_at) SELECT p.id,v.field_id,v.value_text,unixepoch()*1000 FROM v JOIN posts p ON p.board='gallery' AND p.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM users);
