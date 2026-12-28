-- 원래 문구 그대로인 글과 안내만 다듬는다. 직접 고친 내용은 바꾸지 않는다.
UPDATE posts SET body='<p>초록 이름표를 단 분께 예배 보러 왔다고 말씀해 주시면 자리까지 안내해 드립니다.</p>' WHERE board='first' AND slug='first-2' AND body='<p>초록 이름표를 단 분께 처음 왔다고 말씀해 주시면 자리까지 안내해 드립니다.</p>';
UPDATE posts SET excerpt='초록 이름표를 단 분께 예배 보러 왔다고 말씀해 주시면 자리까지 안내해 드립니다.' WHERE board='first' AND slug='first-2' AND excerpt='초록 이름표를 단 분께 처음 왔다고 말씀해 주시면 자리까지 안내해 드립니다.';
UPDATE posts SET title='새해 떡국 나눔' WHERE board='news' AND slug='news-2' AND title='새해 첫 주 떡국 나눔';
UPDATE boards SET description='맨 위 글의 제목은 교회 이름이며, 전화번호와 주소, 안내가 홈페이지 전체에 표시됩니다.' WHERE slug='info' AND description='첫 번째 글의 제목은 교회 이름이며, 전화번호와 주소, 안내가 홈페이지 전체에 표시됩니다.';
UPDATE boards SET description='글 하나가 예배 하나입니다. 시각에 맞춰 메인 화면의 해가 움직입니다.' WHERE slug='worship' AND description='글 하나가 예배 하나입니다. 시각에 맞춰 첫 화면의 해가 움직입니다.';
UPDATE boards SET name='오시는 날' WHERE slug='first' AND name='처음 오시는 날';
UPDATE forms SET title='방문 신청' WHERE id='consultation' AND title='첫 방문 신청';
