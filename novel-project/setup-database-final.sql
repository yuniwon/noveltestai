-- 코리올리스의 아이들 - 데이터베이스 초기화 SQL (최종)
-- 실제 스키마에 완전히 맞춤

DO $$
DECLARE
  v_series_id INTEGER;
  v_book_id INTEGER;
BEGIN
  -- 1. 시리즈 생성
  INSERT INTO series (
    name, pen_name, genre, world_type, description,
    total_planned_books, status, main_arc_description, target_total_words
  )
  VALUES (
    '코리올리스의 아이들',
    'Anonymous',
    '하드 SF',
    '우주 거주지',
    '2048년, 인류 최초의 회전식 우주 거주지 "아르키메데스 링"에서 예측하지 못한 공명 사고가 발생한다. 800명의 생명을 구하기 위해 회전 동역학 엔지니어 카일 나카무라는 12시간 안에 링을 안정화해야 한다. 하지만 그의 선택은 딸의 미래와 인류의 분기점을 결정짓게 된다.',
    3,
    'planning',
    '인류가 하나의 종으로 남을 것인가, 환경에 따라 분기할 것인가?',
    360000
  )
  RETURNING id INTO v_series_id;

  RAISE NOTICE '✅ 시리즈 생성: ID = %', v_series_id;

  -- 2. 첫 번째 책 생성
  INSERT INTO books (
    series_id, book_number, title, subtitle,
    main_case_description, target_word_count, target_chapters, status
  )
  VALUES (
    v_series_id,
    1,
    '공명',
    'Resonance',
    '아르키메데스 링 섹터 7에서 구조적 공명이 발생한다. 12시간 내에 해결하지 못하면 링 전체가 붕괴된다. 카일 나카무라는 제한된 자원과 시간, 그리고 딸의 미래 사이에서 선택해야 한다.',
    120000,
    30,
    'planning'
  )
  RETURNING id INTO v_book_id;

  RAISE NOTICE '✅ 책 생성: ID = %', v_book_id;

  -- 3. 캐릭터 생성

  INSERT INTO characters (
    series_id, name, character_type, age, occupation,
    physical_description, personality_traits, background_story,
    motivations, weaknesses, character_arc_summary,
    importance_level, status
  )
  VALUES
  -- 카일 나카무라 (주인공)
  (
    v_series_id,
    '카일 나카무라',
    'protagonist',
    38,
    '회전 동역학 엔지니어',
    '키 175cm, 마른 체형, 검은 머리, 항상 헝클어진 상태, 손에 굳은살, 눈 아래 다크서클',
    '완벽주의자, 냉소적 유머, 고집, 책임감, INTJ. "계산부터" 사고방식. 위기 중 드라이한 농담.',
    'MIT 박사, 회전 동역학 전문가. 29세에 아르키메데스 링 프로젝트 참여. 2045년 회전 테스트 중 공명 사고를 막아 영웅이 됨. 이후 상주 엔지니어로 임명되었으나 과도한 기대와 책임감에 시달림. 딸 히나(7세)가 지구 중력 적응 불가능 판정을 받으면서 가족과 임무 사이에서 고민.',
    '800명의 생명을 지키는 것, 딸 히나의 미래, 링의 안전성 증명',
    '전자공학 문외한, 인간관계 서툼, 과도한 책임감, 실패에 대한 공포',
    '완벽주의를 극복하고, 다른 사람을 신뢰하며, 불완전함을 받아들이는 여정',
    10,
    'active'
  ),
  -- 히나 나카무라 (딸)
  (
    v_series_id,
    '히나 나카무라',
    'child',
    7,
    '학생',
    '골밀도 55%, 심장 근육 약함, 키 작음 (저중력 환경). 밝은 눈빛.',
    '순수함, 호기심, 천재적 공간 지각력, 직관적 물리 이해',
    '2041년 아르키메데스 링에서 출생. 우주에서 태어난 첫 세대 "코리올리스 아이들" 중 한 명. 코리올리스 효과를 5살에 이해하고 7살에 암산. 2048년 2월 지구 중력 적응 불가능 판정을 받음.',
    '아빠와 함께 있고 싶음, 우주를 이해하고 싶음, 지구인이 되고 싶지 않음',
    NULL,
    '새로운 인류 종의 상징. 지구로 돌아갈 수 없는 첫 세대. 인류 분기점의 구체화',
    9,
    'active'
  ),
  -- 에밀리 나카무라 (아내)
  (
    v_series_id,
    '에밀리 나카무라',
    'ally',
    36,
    '달 지질학자',
    '활동적인 체형, 강인한 인상, 짧은 갈색 머리',
    '감성적, 낙관주의자, 강인함, 포기하지 않음, 희망 중시',
    '스탠포드 대학 행성과학 박사. 달 헬륨-3 매장량 연구. 2043년 달 기지 "셀레네"에서 카일과 만나 2044년 결혼. 2041년 링에서 히나 출산 후 달로 복귀. 현재 셀레네 기지 근무 중.',
    '딸 히나를 지구로 데려가 재활 치료 시도, 가족 재결합',
    '카일과의 가치관 충돌 (논리 vs 감정)',
    '희망과 현실 사이에서 어머니로서의 선택을 고민. 과학자로서 불가능을 알지만 어머니로서 포기할 수 없는 딜레마',
    8,
    'active'
  ),
  -- Dr. 아마르 싱
  (
    v_series_id,
    'Dr. 아마르 싱',
    'mentor',
    52,
    '링 수석 의료관',
    '온화한 인상, 흰머리 섞인 검은 머리, 차분한 목소리',
    '냉정함, 공감 능력, 윤리적, 환자 최우선, 조용한 카리스마',
    'AIIMS 델리 의대 졸업, NASA 우주비행사 의학 훈련 프로그램 이수, ISS 6개월 체류 경험. 2046년 아들 라지(12세)를 코리올리스 부적응으로 잃음. 인도 정부 압력으로 강제 지구 이송, 재활 치료 중 심부전 사망. 코리올리스 증후군 연구 권위자, "귀환 불가능선" 개념 정립.',
    '같은 비극이 반복되지 않게 하기, 히나 보호',
    '과거 트라우마 (아들의 죽음에 대한 죄책감)',
    '과거의 트라우마를 극복하고 히나를 지키려는 조력자. 카일에게 의학적 조언과 정서적 지지 제공',
    7,
    'active'
  ),
  -- 타냐 볼코바
  (
    v_series_id,
    '타냐 볼코바',
    'ally',
    29,
    '구조 기술자 / 용접공',
    '근육질 체형, 짧은 금발, 항상 작업복, 손에 화상 자국',
    '거침없음, 실용주의, 유머, 충성심, 직설적',
    '시베리아 노보시비르스크 출신. 노보시비르스크 공과대학 구조공학과 졸업. 2045년부터 아르키메데스 링 건설 초기부터 참여. 무중력 용접 전문가. 지구에 남은 가족 없음 (부모 사망, 형제 없음). 링이 곧 집.',
    '링을 지키는 것, 동료들과 함께 하는 것, 우주에서 평생 살기',
    '교육 부족으로 이론 약함, 지구 향수 없음',
    '카일의 현장 파트너, 이론과 실천의 조화. 가족 없는 사람으로서 카일의 가족 고민 대비',
    7,
    'active'
  ),
  -- 리처드 옹
  (
    v_series_id,
    '리처드 옹',
    'antagonist',
    61,
    '링 관리국장',
    '깔끔한 정장, 회색 머리, 피곤한 눈빛, 언제나 긴장한 표정',
    '관료적, 현실주의자, 책임감, 피곤함, 영웅 놀이 혐오',
    '싱가포르 국립대학교 공공정책 박사. 전직 ISS 프로그램 매니저. 2040년대 초 화성 궤도 정거장 첫 관리자. 2042년 화성 정거장 사고에서 동료 3명 잃음 (한 엔지니어의 영웅적 수리 시도 실패로 폭발). 이후 안전 제일주의자로 변모. 2047년 링 관리국장 임명.',
    '800명의 안전 확보, 더 이상의 영웅 놀이로 인한 사고 방지',
    '과거 트라우마로 인한 과도한 안전 집착, 카일 불신',
    '영웅주의 vs 현실주의의 대립 구조. 카일의 거울상. 결국 카일을 신뢰하게 될 가능성',
    8,
    'active'
  );

  RAISE NOTICE '✅ 캐릭터 6명 생성 완료';

  -- 4. 세계관 요소 (Locations)

  INSERT INTO locations (
    series_id, name, location_type, description,
    significance, access_restrictions
  )
  VALUES
  (
    v_series_id,
    '아르키메데스 링',
    'station',
    'L5 라그랑주점에 위치한 인류 최초의 회전식 거주지. 직경 800m 토러스 구조, 분당 2회전으로 0.9G 생성. 800명 거주 가능. 자기 베어링으로 회전부와 비회전 허브 분리. 능동 댐핑 시스템으로 진동 제어. 레골리스 충진 구조재로 방사선 차폐.',
    '인류 최초 회전식 거주지. 코리올리스 세대의 본거지. 인류 분기점의 현장.',
    'public'
  ),
  (
    v_series_id,
    '셀레네 달 기지',
    'facility',
    '달 표면 교토-카지마 공동 프로젝트 거주지. 600명 거주 가능. 인공중력 연구 시설 운영. 달 레골리스 활용 건축 기술 실증. 헬륨-3 채굴 기지.',
    '달 자원 채굴 및 연구의 중심지. 에밀리의 근무지.',
    'restricted'
  ),
  (
    v_series_id,
    '프로메테우스-1 핵융합로',
    'facility',
    '링의 주 전력원. 500MW급 토카막 핵융합로. D-T 반응. 자기 재결합 제어 기술로 연속 운전 가능. 플라즈마 점화까지 72시간 소요.',
    '링의 생명선. 전력 공급의 단일 실패점.',
    'highly_restricted'
  );

  RAISE NOTICE '✅ 장소 3곳 생성 완료';

  -- 완료 메시지
  RAISE NOTICE '';
  RAISE NOTICE '🎉 데이터베이스 초기화 완료!';
  RAISE NOTICE '================================================';
  RAISE NOTICE '시리즈: 코리올리스의 아이들 (ID: %)', v_series_id;
  RAISE NOTICE '책: 공명 (Resonance) (ID: %)', v_book_id;
  RAISE NOTICE '캐릭터: 6명';
  RAISE NOTICE '장소: 3곳';
  RAISE NOTICE '================================================';

END $$;

-- 확인 쿼리
SELECT '' as separator;
SELECT '=== 입력 데이터 확인 ===' as status;
SELECT '' as separator;
SELECT '📚 시리즈' as category, name, genre, status FROM series WHERE name = '코리올리스의 아이들';
SELECT '' as separator;
SELECT '📖 책' as category, title, target_word_count, target_chapters FROM books WHERE title = '공명';
SELECT '' as separator;
SELECT '👥 캐릭터' as category, name, character_type, age, occupation FROM characters WHERE series_id = (SELECT id FROM series WHERE name = '코리올리스의 아이들' ORDER BY id DESC LIMIT 1);
SELECT '' as separator;
SELECT '🌍 장소' as category, name, location_type FROM locations WHERE series_id = (SELECT id FROM series WHERE name = '코리올리스의 아이들' ORDER BY id DESC LIMIT 1);
