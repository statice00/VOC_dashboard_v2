# VOC 대시보드 (Voice of Customer Dashboard)

이 프로젝트는 금감원 민원, VOC, 콜센터(수시팀)에 대한 데이터를 대시보드로 보여주고, 메일을 자동으로 발송하는 프로젝트입니다.

ERD 문서를 기반으로 구축된 VOC(Voice of Customer) 데이터 분석 대시보드로, 각 데이터 소스별로 분리된 전용 분석 시스템을 제공합니다.

## 🚀 주요 기능

### 📊 분리된 대시보드 시스템
- **VOC 대시보드**: 고객의 소리 전용 분석 (고객만족도, 긴급도, 상품/서비스 카테고리)
- **콜센터 대시보드**: 상담 및 통화 품질 분석 (통화시간, 상담사 성과, 첫 통화 해결률)
- **금감원 대시보드**: 금융감독원 민원 분석 (귀책/비귀책, PL부서 구분, 처리방법)
- **종합 대시보드**: 전체 데이터 통합 분석
- **트렌드 분석**: 12주간 변화 추이 및 키워드 분석

### ⚙️ 관리 기능
- **파일 업로드**: 3개 채널별 Excel/CSV 파일 업로드
- **이메일 수신자 관리**: 리포트 수신자 추가/삭제 (최대 50명)
- **실시간 데이터**: Supabase 실시간 데이터 연동
- **자동 메일 발송**: 정기 리포트 자동 발송

## 🛠️ 기술 스택

### Frontend
- **Next.js 15** - React 프레임워크 (App Router)
- **TypeScript** - 타입 안전성
- **Tailwind CSS** - 유틸리티 기반 스타일링
- **Shadcn/ui** - 접근성 높은 UI 컴포넌트
- **TanStack Query** - 서버 상태 관리
- **Recharts** - 데이터 시각화
- **Lucide React** - 아이콘 라이브러리

### Backend & Database
- **Supabase** - Backend-as-a-Service
- **PostgreSQL** - 관계형 데이터베이스
- **Row Level Security** - 데이터 보안

### 개발 도구
- **ESLint** - 코드 품질 관리
- **TypeScript** - 타입 체크
- **Tailwind CSS** - 스타일링

## 📁 프로젝트 구조

```
src/
├── app/                          # Next.js App Router
│   ├── dashboard/               # 대시보드 페이지들
│   │   ├── overview/           # 종합 대시보드
│   │   ├── voc/                # VOC 전용 대시보드
│   │   ├── call-center/        # 콜센터 전용 대시보드
│   │   ├── gov/                # 금감원 전용 대시보드
│   │   └── trend/              # 트렌드 분석
│   ├── admin/                  # 관리자 기능
│   │   └── file-upload/        # 파일 업로드
│   └── settings/               # 설정 페이지들
│       └── email-recipients/   # 이메일 수신자 관리
├── components/                  # 재사용 가능한 컴포넌트
│   ├── ui/                     # Shadcn/ui 컴포넌트
│   ├── layout/                 # 레이아웃 컴포넌트
│   └── dashboard/              # 대시보드 전용 컴포넌트
├── features/                   # 기능별 모듈
│   └── dashboard/              # 대시보드 API 및 로직
│       ├── voc-complaints-api.ts
│       ├── call-center-complaints-api.ts
│       ├── gov-complaints-api.ts
│       └── file-upload-api.ts
├── lib/                        # 유틸리티 함수들
│   ├── supabase.ts            # Supabase 클라이언트
│   └── utils.ts               # 공통 유틸리티
└── hooks/                      # 커스텀 훅들
    └── use-toast.ts           # 토스트 훅
```

## 🗄️ 분리된 데이터베이스 스키마

### VOC 전용 테이블 (voc_complaints)
```sql
- id: 고유 식별자
- received_at: 접수일
- iso_week: ISO 주차
- customer_satisfaction_score: 고객만족도 (1-5)
- urgency_level: 긴급도
- product_service_category: 상품/서비스 카테고리
- complaint_type: 민원 유형 (불만/제안/칭찬/문의)
- follow_up_required: 후속조치 필요여부
- customer_impact_level: 고객영향도
- resolution_time_hours: 해결 소요시간
- customer_feedback: 고객 피드백
```

### 콜센터 전용 테이블 (call_center_complaints)
```sql
- id: 고유 식별자
- received_at: 접수일
- iso_week: ISO 주차
- call_duration_minutes: 통화시간
- wait_time_minutes: 대기시간
- agent_id: 상담사 ID
- agent_team: 상담사 팀
- call_quality_score: 통화품질점수 (1-10)
- first_call_resolution: 첫 통화 해결여부
- escalated_to_supervisor: 상급자 에스컬레이션
- callback_required: 재통화 필요여부
- call_start_time: 통화 시작시간
- call_end_time: 통화 종료시간
```

### 금감원 전용 테이블 (gov_complaints)
```sql
- id: 고유 식별자
- received_at: 접수일
- iso_week: ISO 주차
- complaint_number: 민원번호
- customer_type: 고객유형 (개인/법인/기타)
- complaint_channel: 접수채널
- damage_amount: 피해금액
- responsibility_type: 귀책유형 (귀책/비귀책/판단중)
- responsible_department: 귀책부서
- pl_department_type: PL부서 구분
- resolution_method: 처리방법
- resolution_status: 처리상태
- resolution_days: 처리 소요일
- case_priority: 사건 우선순위
```

## 🎨 디자인 시스템

### 채널별 색상 테마
- **VOC**: 파란색 계열 (#3B82F6)
- **콜센터**: 초록색 계열 (#10B981)
- **금감원**: 보라색 계열 (#9333EA)
- **종합**: 주황색 계열 (#D97706)

### UI 컴포넌트
- 카드 기반 레이아웃
- 반응형 디자인 (모바일/태블릿/데스크톱)
- 접근성 AA 등급 준수
- 호버 애니메이션 및 트랜지션

## 🚀 시작하기

### 1. 저장소 클론
```bash
git clone https://github.com/AJINMOM/voc-dashboard.git
cd voc-dashboard
```

### 2. 의존성 설치
```bash
npm install
```

### 3. 환경 변수 설정
`.env.local` 파일을 생성하고 다음 내용을 추가:
```env
# Supabase 설정
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key

# 이메일 발송 설정 (선택사항 - 실제 이메일 발송을 위해 필요)
EMAILJS_SERVICE_ID=your_service_id
EMAILJS_TEMPLATE_ID=your_template_id
EMAILJS_PUBLIC_KEY=your_public_key
```

### 4. 데이터베이스 마이그레이션
Supabase에서 다음 순서로 마이그레이션 실행:
```sql
-- 1. 기존 데이터 정리
supabase/migrations/20250103_cleanup_legacy_tables.sql

-- 2. 새로운 테이블 생성
supabase/migrations/20250103_create_voc_complaints_tables.sql
supabase/migrations/20250103_create_call_center_complaints_tables.sql
supabase/migrations/20250103_create_gov_complaints_tables.sql
```

### 5. 개발 서버 실행
```bash
npm run dev
```

### 6. 브라우저에서 확인
http://localhost:3000 에서 대시보드를 확인할 수 있습니다.

## 📧 이메일 발송 설정

실제 이메일 발송을 위해서는 이메일 서비스 설정이 필요합니다.

### EmailJS 설정 (권장 - 무료)

1. **[EmailJS](https://www.emailjs.com/) 계정 생성** (월 200개 무료)
2. **Gmail 서비스 연결**: Dashboard > Email Services > Add New Service
3. **템플릿 생성**: Dashboard > Email Templates > Create New Template
4. **환경 변수 설정**: 위의 EMAILJS 관련 변수들 설정
5. **개발 서버 재시작**: `npm run dev`

### 테스트 방법
1. `/settings/email-recipients` 접속
2. 이메일 추가 후 "추가 + 발송" 클릭
3. 토스트 메시지 확인:
   - ✅ "실제 이메일 발송 성공!" → 설정 완료
   - ⚠️ "시뮬레이션 모드" → 환경 변수 재확인 필요

## 📊 주요 기능 설명

### 분리된 대시보드 시스템
각 데이터 소스별로 고유한 특성을 반영한 전용 대시보드:
- **고유 필드**: 각 소스의 특성에 맞는 전용 데이터 필드
- **전용 KPI**: 각 소스별 의미있는 핵심 지표
- **맞춤형 차트**: 각 소스의 분석 목적에 최적화된 시각화

### 파일 업로드 시스템
- 3개 채널별 Excel/CSV 파일 지원
- 실시간 업로드 진행상황 표시
- 파일 구조 검증 및 오류 처리
- 중복 데이터 처리

### 이메일 자동 발송
- 정기 리포트 자동 생성
- 수신자 그룹 관리 (최대 50명)
- 이메일 템플릿 시스템

## 🔒 보안 고려사항

- **Row Level Security (RLS)** 정책 적용
- **환경 변수**를 통한 민감 정보 보호
- **이메일 수신자 소프트 삭제**
- **입력 데이터 검증** 및 sanitization

## 📈 향후 개선 사항

- [ ] 실시간 알림 시스템
- [ ] 데이터 내보내기 기능 (PDF, Excel)
- [ ] 고급 필터링 및 검색 옵션
- [ ] 모바일 앱 개발
- [ ] AI 기반 키워드 분석
- [ ] 다국어 지원

## 🤝 기여하기

1. 이 저장소를 포크합니다
2. 기능 브랜치를 생성합니다 (`git checkout -b feature/AmazingFeature`)
3. 변경사항을 커밋합니다 (`git commit -m 'Add some AmazingFeature'`)
4. 브랜치에 푸시합니다 (`git push origin feature/AmazingFeature`)
5. Pull Request를 생성합니다

## 📝 라이선스

이 프로젝트는 MIT 라이선스 하에 배포됩니다.

## 📞 문의

프로젝트에 대한 문의사항이 있으시면 GitHub Issues를 통해 연락주세요.

---

**개발자**: AI Assistant  
**버전**: 2.0.0 (분리된 데이터 구조)  
**최종 업데이트**: 2025년 1월
