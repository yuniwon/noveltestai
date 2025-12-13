/**
 * 코리올리스의 아이들 - 데이터베이스 초기화 스크립트
 * Book Series MCP 데이터베이스에 시리즈, 책, 캐릭터, 세계관 정보 입력
 */

const { Pool } = require('pg');

const pool = new Pool({
  host: 'localhost',
  port: 5432,
  database: 'book_series',
  user: 'writer',
  password: 'secure_writing_password_2025'
});

async function setupDatabase() {
  const client = await pool.connect();

  try {
    console.log('🚀 데이터베이스 초기화 시작...\n');

    // 1. 시리즈 생성
    console.log('📚 시리즈 생성 중...');
    const seriesResult = await client.query(`
      INSERT INTO series (title, description, genre, target_audience, status)
      VALUES (
        '코리올리스의 아이들',
        '2048년, 인류 최초의 회전식 우주 거주지 "아르키메데스 링"에서 예측하지 못한 공명 사고가 발생한다. 800명의 생명을 구하기 위해 회전 동역학 엔지니어 카일 나카무라는 12시간 안에 링을 안정화해야 한다. 하지만 그의 선택은 딸의 미래와 인류의 분기점을 결정짓게 된다.',
        '하드 SF',
        '성인, SF 애호가',
        'planning'
      )
      RETURNING id;
    `);
    const seriesId = seriesResult.rows[0].id;
    console.log(`✅ 시리즈 생성 완료 (ID: ${seriesId})\n`);

    // 2. 첫 번째 책 생성
    console.log('📖 책 생성 중...');
    const bookResult = await client.query(`
      INSERT INTO books (
        series_id, title, book_number, description,
        target_word_count, status, themes
      )
      VALUES (
        $1,
        '공명 (Resonance)',
        1,
        '아르키메데스 링 섹터 7에서 구조적 공명이 발생한다. 12시간 내에 해결하지 못하면 링 전체가 붕괴된다. 카일 나카무라는 제한된 자원과 시간, 그리고 딸의 미래 사이에서 선택해야 한다.',
        120000,
        'planning',
        ARRAY['과학적 정합성', '문제 해결', '가족', '인류 분기점', '영웅주의 vs 현실주의']
      )
      RETURNING id;
    `, [seriesId]);
    const bookId = bookResult.rows[0].id;
    console.log(`✅ 책 생성 완료 (ID: ${bookId})\n`);

    // 3. 캐릭터 생성
    console.log('👥 캐릭터 등록 중...');

    const characters = [
      {
        name: '카일 나카무라',
        role: 'protagonist',
        age: 38,
        occupation: '회전 동역학 엔지니어',
        physical_description: '키 175cm, 마른 체형, 검은 머리, 항상 헝클어진 상태, 손에 굳은살, 눈 아래 다크서클',
        personality_traits: ARRAY['완벽주의자', '냉소적 유머', '고집', '책임감', 'INTJ'],
        background_story: 'MIT 박사, 29세에 아르키메데스 링 프로젝트 참여. 2045년 회전 테스트 중 공명 사고를 막아 영웅이 됨. 이후 상주 엔지니어로 임명되었으나 과도한 기대와 책임감에 시달림.',
        motivation: '800명의 생명을 지키는 것, 딸 히나의 미래',
        fears: '실패에 대한 공포, 가족을 잃는 것',
        skills: ARRAY['회전 동역학', '구조 진동 분석', '코리올리스 효과 전문', '즉흥 문제 해결'],
        weaknesses: ARRAY['전자공학 문외한', '인간관계 서툼', '과도한 책임감'],
        arc_summary: '완벽주의를 극복하고, 다른 사람을 신뢰하며, 불완전함을 받아들이는 여정'
      },
      {
        name: '히나 나카무라',
        role: 'supporting',
        age: 7,
        occupation: '학생 (우주 태생)',
        physical_description: '골밀도 55%, 심장 근육 약함, 키 작음 (저중력 환경)',
        personality_traits: ARRAY['순수함', '호기심', '천재적 공간 지각력'],
        background_story: '2041년 아르키메데스 링에서 출생. 우주에서 태어난 첫 세대. 코리올리스 효과를 5살에 이해하고 7살에 암산. 2048년 2월 지구 중력 적응 불가능 판정.',
        motivation: '아빠와 함께 있고 싶음, 우주를 이해하고 싶음',
        fears: '지구로 가는 것, 가족이 떨어지는 것',
        skills: ARRAY['3차원 회전 운동 직관', '코리올리스 효과 계산'],
        arc_summary: '새로운 인류 종의 상징. 지구로 돌아갈 수 없는 첫 세대'
      },
      {
        name: '에밀리 나카무라',
        role: 'supporting',
        age: 36,
        occupation: '달 지질학자',
        physical_description: '활동적인 체형, 강인한 인상',
        personality_traits: ARRAY['감성적', '낙관주의자', '강인함', '포기하지 않음'],
        background_story: '스탠포드 행성과학 박사. 달 헬륨-3 연구. 2043년 달 기지에서 카일과 만나 2044년 결혼. 현재 셀레네 기지 근무.',
        motivation: '딸 히나를 지구로 데려가 재활 치료 시도',
        fears: '딸의 미래가 결정되는 것, 가족이 뿔뿔이 흩어지는 것',
        skills: ARRAY['지질학', '달 자원 탐사', '낙관적 문제 접근'],
        arc_summary: '희망과 현실 사이에서 어머니로서의 선택을 고민'
      },
      {
        name: 'Dr. 아마르 싱',
        role: 'supporting',
        age: 52,
        occupation: '링 수석 의료관',
        physical_description: '온화한 인상, 흰머리 섞인 검은 머리',
        personality_traits: ARRAY['냉정함', '공감 능력', '윤리적', '환자 최우선'],
        background_story: 'AIIMS 델리 의대 졸업, NASA 우주비행사 의학 훈련, ISS 6개월 체류. 2046년 아들을 코리올리스 부적응으로 잃음. 코리올리스 증후군 연구 권위자.',
        motivation: '같은 비극이 반복되지 않게 하기',
        fears: '또 다른 아이를 잃는 것',
        skills: ARRAY['우주 의학', '코리올리스 증후군', '저중력 생리학'],
        arc_summary: '과거의 트라우마를 극복하고 히나를 지키려는 조력자'
      },
      {
        name: '타냐 볼코바',
        role: 'supporting',
        age: 29,
        occupation: '구조 기술자 / 용접공',
        physical_description: '근육질 체형, 짧은 금발, 항상 작업복',
        personality_traits: ARRAY['거침없음', '실용주의', '유머', '충성심'],
        background_story: '시베리아 출신, 노보시비르스크 공대. 2045년부터 링 건설 참여. 무중력 용접 전문가. 지구에 남은 가족 없음.',
        motivation: '링을 지키는 것, 동료들과 함께 하는 것',
        fears: '지구로 돌아가는 것 (집이 없음)',
        skills: ARRAY['무중력 용접', '즉흥 수리', '현장 감각'],
        arc_summary: '카일의 현장 파트너, 이론과 실천의 조화'
      },
      {
        name: '리처드 옹',
        role: 'antagonist',
        age: 61,
        occupation: '링 관리국장',
        physical_description: '깔끔한 정장, 회색 머리, 피곤한 눈빛',
        personality_traits: ARRAY['관료적', '현실주의자', '책임감', '피곤함'],
        background_story: '싱가포르 국립대 공공정책 박사. 전직 ISS 프로그램 매니저. 2042년 화성 정거장 사고에서 동료 3명 잃음 (영웅적 수리 시도 실패). 2047년 링 관리국장 임명.',
        motivation: '800명의 안전, 더 이상의 영웅 놀이 방지',
        fears: '또 다른 사고, 책임 회피',
        skills: ARRAY['행정 관리', '위기 관리', '정치적 협상'],
        arc_summary: '영웅주의 vs 현실주의의 대립. 카일의 거울상'
      }
    ];

    for (const char of characters) {
      const result = await client.query(`
        INSERT INTO characters (
          name, role, age, occupation, physical_description,
          personality_traits, background_story, motivation, fears,
          skills, weaknesses, arc_summary
        )
        VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12)
        RETURNING id, name;
      `, [
        char.name,
        char.role,
        char.age,
        char.occupation,
        char.physical_description,
        char.personality_traits || [],
        char.background_story,
        char.motivation,
        char.fears,
        char.skills || [],
        char.weaknesses || [],
        char.arc_summary
      ]);
      console.log(`  ✅ ${result.rows[0].name} (ID: ${result.rows[0].id})`);
    }

    console.log('\n🌍 세계관 요소 등록 중...');

    // 4. 세계관 요소 (Locations)
    const locations = [
      {
        name: '아르키메데스 링',
        location_type: 'space_habitat',
        description: 'L5 라그랑주점에 위치한 인류 최초의 회전식 거주지. 직경 800m 토러스 구조, 분당 2회전으로 0.9G 생성. 800명 거주 가능.',
        notable_features: ['코리올리스 효과', '자기 베어링', '능동 댐핑 시스템', '레골리스 방사선 차폐'],
        history: '2045년 건설 시작, 2048년 1차 거주 구역 완성',
        current_status: '운영 중, 공명 사고 발생'
      },
      {
        name: '셀레네 달 기지',
        location_type: 'moon_base',
        description: '달 표면 교토-카지마 거주지. 600명 거주 가능. 인공중력 연구 시설.',
        notable_features: ['레골리스 건축', '헬륨-3 채굴', '인공중력 실험실'],
        history: '2047년 완공',
        current_status: '운영 중, 에밀리 근무지'
      },
      {
        name: '프로메테우스-1 핵융합로',
        location_type: 'power_plant',
        description: '링의 주 전력원. 500MW급 토카막 핵융합로. D-T 반응.',
        notable_features: ['72시간 재시동 시간', '자급자족 전력'],
        current_status: '정상 작동'
      }
    ];

    for (const loc of locations) {
      const result = await client.query(`
        INSERT INTO locations (
          name, location_type, description, notable_features,
          history, current_status
        )
        VALUES ($1, $2, $3, $4, $5, $6)
        RETURNING id, name;
      `, [
        loc.name,
        loc.location_type,
        loc.description,
        loc.notable_features || [],
        loc.history,
        loc.current_status
      ]);
      console.log(`  ✅ ${result.rows[0].name} (ID: ${result.rows[0].id})`);
    }

    console.log('\n✨ 데이터베이스 초기화 완료!');
    console.log('\n📊 요약:');
    console.log(`  - 시리즈: 코리올리스의 아이들`);
    console.log(`  - 책: 공명 (Resonance)`);
    console.log(`  - 캐릭터: 6명`);
    console.log(`  - 장소: 3곳`);
    console.log('\n🎉 모든 설정이 Book Series MCP에 저장되었습니다!');

  } catch (error) {
    console.error('❌ 오류 발생:', error);
    throw error;
  } finally {
    client.release();
    await pool.end();
  }
}

// 실행
setupDatabase().catch(console.error);
