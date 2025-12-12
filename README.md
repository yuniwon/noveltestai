# 소설 작성 프로젝트 - MCP 서버 설정

하드 SF 소설 작성을 위한 MCP(Model Context Protocol) 서버 환경입니다.

## 설치된 MCP 서버

### 1. **ArXiv MCP Server**
과학 논문 검색 및 연구 자료 접근
- 물리학, 천문학, 컴퓨터과학 등 최신 연구 논문 검색
- 과학적 설정의 근거 마련

### 2. **Book Series MCP**
소설 시리즈 관리 및 세계관 구축
- **Character Development**: 캐릭터 관리 및 관계 추적
- **Plot Management**: 플롯 라인 및 타임라인 관리
- **World Building**: 세계관 요소 및 장소 관리
- **Writing Production**: 집필 진행도 및 목표 추적
- **Research & Continuity**: 스토리 일관성 유지

### 3. **Knowledge Base MCP Server**
지식 베이스 및 연구 자료 저장
- 시맨틱 검색 기능
- 연구 자료 정리 및 검색

## 초기 설정 필요 사항

### Book Series MCP 데이터베이스 설정

Book Series MCP를 사용하려면 PostgreSQL 데이터베이스가 필요합니다:

#### 옵션 A: Docker 사용 (권장)

```bash
cd mcp-servers/book-series-mcp
# Docker가 설치되어 있어야 합니다
pwsh ./db-docker-tools.ps1 -setup
```

#### 옵션 B: 기존 PostgreSQL 사용

```bash
# PostgreSQL에서 데이터베이스 생성
psql -U postgres
CREATE DATABASE book_series;
CREATE USER writer WITH PASSWORD 'secure_writing_password_2025';
GRANT ALL PRIVILEGES ON DATABASE book_series TO writer;
\q

# 스키마 초기화
cd mcp-servers/book-series-mcp
psql -U writer -d book_series -f init.sql
```

### Knowledge Base 생성

지식 베이스를 사용하려면 먼저 생성해야 합니다:

```bash
# uvx를 사용하여 지식 베이스 생성 (문서가 있는 경우)
uvx --from kb-mcp-server kb-build --input /path/to/documents --config mcp-servers/kb-mcp-server/src/kb_builder/configs/general_knowledge.yml

# 또는 빈 지식 베이스 디렉토리 생성
mkdir -p knowledge_base
```

## MCP 서버 사용 방법

MCP 설정은 `.claude/.mcp.json` 파일에 정의되어 있습니다.

### Claude Code에서 사용

Claude Code를 재시작하면 자동으로 MCP 서버들이 로드됩니다.

사용 가능한 MCP 서버들:
- `arxiv`: 과학 논문 검색
- `character-development`: 캐릭터 관리
- `plot-management`: 플롯 관리
- `world-building`: 세계관 구축
- `writing-production`: 집필 진행도 관리
- `research-continuity`: 연구 및 일관성 관리
- `knowledge-base`: 지식 베이스 검색

### 예시 작업 흐름

1. **과학 연구 수집**: ArXiv MCP로 관련 논문 검색
2. **지식 베이스 저장**: 수집한 자료를 Knowledge Base에 저장
3. **세계관 구축**: World Building MCP로 과학 기술 체계 정리
4. **캐릭터 생성**: Character Development MCP로 캐릭터 관리
5. **플롯 작성**: Plot Management MCP로 스토리 구조 관리
6. **집필 추적**: Writing Production MCP로 진행도 관리

## 문서

### Book Series MCP
- [Character Knowledge Tracker Guide](mcp-servers/book-series-mcp/docs/character-knowledge-tracker-guide.md)
- [Story Structure Validator Guide](mcp-servers/book-series-mcp/docs/story-structure-validator-guide.md)
- [Docker Database Guide](mcp-servers/book-series-mcp/docs/docker-database-guide.md)

### Knowledge Base MCP
- [README](mcp-servers/kb-mcp-server/README.md)
- 설정 예시: `mcp-servers/kb-mcp-server/src/kb_builder/configs/`

## 문제 해결

### Book Series MCP 데이터베이스 연결 오류
```bash
cd mcp-servers/book-series-mcp
node test-db-connection.js
```

### MCP 서버 상태 확인
Claude Code에서 `/mcp list` 명령으로 서버 상태 확인

### 데이터베이스 백업 (Docker 사용 시)
```bash
cd mcp-servers/book-series-mcp
pwsh ./db-docker-tools.ps1 -backup
```

## 라이센스

각 MCP 서버는 개별 라이센스를 따릅니다. 자세한 내용은 각 서버의 LICENSE 파일을 참조하세요.
