-- 코리올리스의 아이들 - 데이터베이스 초기화 SQL (수정)
-- 실제 Book Series MCP 스키마에 맞춤

-- 1. 시리즈 생성
INSERT INTO series (
  name, pen_name, genre, world_type, description,
  total_planned_books, status, main_arc_description, target_total_words
)
VALUES (
  '코리올리스의 아이들',
  'Anonymous',  -- 필수 필드
  '하드 SF',
  '우주 거주지',
  '2048년, 인류 최초의 회전식 우주 거주지 "아르키메데스 링"에서 예측하지 못한 공명 사고가 발생한다. 800명의 생명을 구하기 위해 회전 동역학 엔지니어 카일 나카무라는 12시간 안에 링을 안정화해야 한다. 하지만 그의 선택은 딸의 미래와 인류의 분기점을 결정짓게 된다.',
  3,  -- 3부작 계획
  'planning',
  '인류가 하나의 종으로 남을 것인가, 환경에 따라 분기할 것인가?',
  360000  -- 전체 3부작 목표 단어 수
)
RETURNING id;

-- 시리즈 ID 확인 (이 값을 아래에 사용)
-- 최신 삽입된 series의 ID를 얻기
DO $$
DECLARE
  v_series_id INTEGER;
  v_book_id INTEGER;
BEGIN
  -- 방금 생성한 시리즈 ID 가져오기
  SELECT id INTO v_series_id FROM series WHERE name = '코리올리스의 아이들' ORDER BY id DESC LIMIT 1;

  -- 2. 첫 번째 책 생성
  INSERT INTO books (
    series_id, book_number, title, subtitle, themes,
    description, target_word_count, status
  )
  VALUES (
    v_series_id,
    1,
    '공명',
    'Resonance',
    '과학적 정합성, 문제 해결, 가족, 인류 분기점, 영웅주의 vs 현실주의',
    '아르키메데스 링 섹터 7에서 구조적 공명이 발생한다. 12시간 내에 해결하지 못하면 링 전체가 붕괴된다. 카일 나카무라는 제한된 자원과 시간, 그리고 딸의 미래 사이에서 선택해야 한다.',
    120000,
    'planning'
  )
  RETURNING id INTO v_book_id;

  -- 3. 캐릭터 생성

  -- 카일 나카무라 (주인공)
  INSERT INTO characters (
    series_id, name, character_type, age, occupation,
    physical_description, personality_traits, background_story,
    motivations, weaknesses, character_arc_summary,
    importance_level, status
  )
  VALUES (
    v_series_id,
    '카일 나카무라',
    'protagonist',
    38,
    '회전 동역학 엔지니어',
    '키 175cm, 마른 체형, 검은 머리, 항상 헝클어진 상태, 손에 굳은살, 눈 아래 다크서클',
    '완벽주의자, 냉소적 유머, 고집, 책임감, INTJ',
    'MIT 박사, 29세에 아르키메데스 링 프로젝트 참여. 2045년 회전 테스트 중 공명 사고를 막아 영웅이 됨. 이후 상주 엔지니어로 임명되었으나 과도한 기대와 책임감에 시달림.',
    '800명의 생명을 지키는 것, 딸 히나의 미래',
    '전자공학 문외한, 인간관계 서툼, 과도한 책임감',
    '완벽주의를 극복하고, 다른 사람을 신뢰하며, 불완전함을 받아들이는 여정',
    10,  -- 주인공이므로 최고 중요도
    'active'
  );

  -- 히나 나카무라 (딸)
  INSERT INTO characters (
    series_id, name, character_type, age, occupation,
    physical_description, personality_traits, background_story,
    motivations, character_arc_summary,
    importance_level, status
  )
  VALUES (
    v_series_id,
    '히나 나카무라',
    'supporting',
    7,
    '학생 (우주 태생)',
    '골밀도 55%, 심장 근육 약함, 키 작음 (저중력 환경)',
    '순수함, 호기심, 천재적 공간 지각력',
    '2041년 아르키메데스 링에서 출생. 우주에서 태어난 첫 세대. 코리올리스 효과를 5살에 이해하고 7살에 암산. 2048년 2월 지구 중력 적응 불가능 판정.',
    '아빠와 함께 있고 싶음, 우주를 이해하고 싶음',
    '새로운 인류 종의 상징. 지구로 돌아갈 수 없는 첫 세대',
    9,
    'active'
  );

  -- 에밀리 나카무라 (아내)
  INSERT INTO characters (
    series_id, name, character_type, age, occupation,
    physical_description, personality_traits, background_story,
    motivations, character_arc_summary,
    importance_level, status
  )
  VALUES (
    v_series_id,
    '에밀리 나카무라',
    'supporting',
    36,
    '달 지질학자',
    '활동적인 체형, 강인한 인상',
    '감성적, 낙관주의자, 강인함, 포기하지 않음',
    '스탠포드 행성과학 박사. 달 헬륨-3 연구. 2043년 달 기지에서 카일과 만나 2044년 결혼. 현재 셀레네 기지 근무.',
    '딸 히나를 지구로 데려가 재활 치료 시도',
    '희망과 현실 사이에서 어머니로서의 선택을 고민',
    8,
    'active'
  );

  -- Dr. 아마르 싱
  INSERT INTO characters (
    series_id, name, character_type, age, occupation,
    physical_description, personality_traits, background_story,
    motivations, character_arc_summary,
    importance_level, status
  )
  VALUES (
    v_series_id,
    'Dr. 아마르 싱',
    'mentor',
    52,
    '링 수석 의료관',
    '온화한 인상, 흰머리 섞인 검은 머리',
    '냉정함, 공감 능력, 윤리적, 환자 최우선',
    'AIIMS 델리 의대 졸업, NASA 우주비행사 의학 훈련, ISS 6개월 체류. 2046년 아들을 코리올리스 부적응으로 잃음. 코리올리스 증후군 연구 권위자.',
    '같은 비극이 반복되지 않게 하기',
    '과거의 트라우마를 극복하고 히나를 지키려는 조력자',
    7,
    'active'
  );

  -- 타냐 볼코바
  INSERT INTO characters (
    series_id, name, character_type, age, occupation,
    physical_description, personality_traits, background_story,
    motivations, character_arc_summary,
    importance_level, status
  )
  VALUES (
    v_series_id,
    '타냐 볼코바',
    'ally',
    29,
    '구조 기술자 / 용접공',
    '근육질 체형, 짧은 금발, 항상 작업복',
    '거침없음, 실용주의, 유머, 충성심',
    '시베리아 출신, 노보시비르스크 공대. 2045년부터 링 건설 참여. 무중력 용접 전문가. 지구에 남은 가족 없음.',
    '링을 지키는 것, 동료들과 함께 하는 것',
    '카일의 현장 파트너, 이론과 실천의 조화',
    7,
    'active'
  );

  -- 리처드 옹
  INSERT INTO characters (
    series_id, name, character_type, age, occupation,
    physical_description, personality_traits, background_story,
    motivations, character_arc_summary,
    importance_level, status
  )
  VALUES (
    v_series_id,
    '리처드 옹',
    'antagonist',
    61,
    '링 관리국장',
    '깔끔한 정장, 회색 머리, 피곤한 눈빛',
    '관료적, 현실주의자, 책임감, 피곤함',
    '싱가포르 국립대 공공정책 박사. 전직 ISS 프로그램 매니저. 2042년 화성 정거장 사고에서 동료 3명 잃음 (영웅적 수리 시도 실패). 2047년 링 관리국장 임명.',
    '800명의 안전, 더 이상의 영웅 놀이 방지',
    '영웅주의 vs 현실주의의 대립. 카일의 거울상',
    8,
    'active'
  );

  -- 4. 세계관 요소 (Locations)

  -- 아르키메데스 링
  INSERT INTO locations (
    series_id, name, location_type, description,
    significance, access_restrictions
  )
  VALUES (
    v_series_id,
    '아르키메데스 링',
    'station',
    'L5 라그랑주점에 위치한 인류 최초의 회전식 거주지. 직경 800m 토러스 구조, 분당 2회전으로 0.9G 생성. 800명 거주 가능.',
    '인류 최초 회전식 거주지, 코리올리스 세대의 본거지',
    'public'
  );

  -- 셀레네 달 기지
  INSERT INTO locations (
    series_id, name, location_type, description,
    significance, access_restrictions
  )
  VALUES (
    v_series_id,
    '셀레네 달 기지',
    'facility',
    '달 표면 교토-카지마 거주지. 600명 거주 가능. 인공중력 연구 시설.',
    '달 자원 채굴 및 연구의 중심지',
    'restricted'
  );

  -- 프로메테우스-1 핵융합로
  INSERT INTO locations (
    series_id, name, location_type, description,
    significance, access_restrictions
  )
  VALUES (
    v_series_id,
    '프로메테우스-1 핵융합로',
    'facility',
    '링의 주 전력원. 500MW급 토카막 핵융합로. D-T 반응.',
    '링의 생명선인 전력 공급원',
    'highly_restricted'
  );

  RAISE NOTICE '✅ 데이터베이스 초기화 완료!';
  RAISE NOTICE '  시리즈 ID: %', v_series_id;
  RAISE NOTICE '  책 ID: %', v_book_id;

END $$;

-- 확인 쿼리
SELECT '=== 입력 완료 확인 ===' as status;
SELECT '✅ 시리즈:' as item, name, genre FROM series WHERE name = '코리올리스의 아이들';
SELECT '✅ 책:' as item, title, target_word_count FROM books WHERE title = '공명';
SELECT '✅ 캐릭터:' as item, name, character_type, age FROM characters WHERE name LIKE '%나카무라%' OR name LIKE '%싱%' OR name LIKE '%볼코바%' OR name LIKE '%옹%';
SELECT '✅ 장소:' as item, name, location_type FROM locations WHERE series_id = (SELECT id FROM series WHERE name = '코리올리스의 아이들' ORDER BY id DESC LIMIT 1);
