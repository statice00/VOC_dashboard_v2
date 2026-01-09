-- ===============================================
-- 전체 테이블 생성 스크립트
-- Supabase 대시보드 SQL Editor에서 실행하세요
-- ===============================================

-- 1. VOC 민원 테이블들
CREATE TABLE IF NOT EXISTS voc_complaints (
    id TEXT PRIMARY KEY,
    received_at DATE NOT NULL,
    iso_week TEXT NOT NULL,
    customer_id TEXT,
    customer_type TEXT NOT NULL CHECK (customer_type IN ('개인', '기업', '소상공인')),
    contact_channel TEXT NOT NULL CHECK (contact_channel IN ('홈페이지', '모바일앱', '이메일', '전화', '방문')),
    complaint_title TEXT NOT NULL,
    complaint_content TEXT NOT NULL,
    customer_satisfaction_score INTEGER CHECK (customer_satisfaction_score BETWEEN 1 AND 5),
    urgency_level TEXT NOT NULL CHECK (urgency_level IN ('낮음', '보통', '높음', '긴급')),
    product_service_category TEXT NOT NULL,
    complaint_type TEXT NOT NULL CHECK (complaint_type IN ('불만', '제안', '칭찬', '문의')),
    resolution_type TEXT CHECK (resolution_type IN ('즉시해결', '부서이관', '정책변경', '시스템개선')),
    responsible_department TEXT,
    assigned_staff TEXT,
    priority_score INTEGER CHECK (priority_score BETWEEN 1 AND 10),
    customer_impact_level TEXT NOT NULL CHECK (customer_impact_level IN ('개인', '다수고객', '전사영향')),
    follow_up_required BOOLEAN NOT NULL DEFAULT FALSE,
    status TEXT NOT NULL CHECK (status IN ('접수', '분석중', '처리중', '완료', '보류')),
    resolution_date DATE,
    resolution_time_hours INTEGER,
    customer_feedback TEXT,
    uploaded_at TIMESTAMP WITH TIME ZONE NOT NULL,
    source_file_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS voc_complaints_agg (
    iso_week TEXT PRIMARY KEY,
    total_count INTEGER NOT NULL DEFAULT 0,
    by_customer_type_individual INTEGER NOT NULL DEFAULT 0,
    by_customer_type_business INTEGER NOT NULL DEFAULT 0,
    by_customer_type_small_business INTEGER NOT NULL DEFAULT 0,
    by_channel_website INTEGER NOT NULL DEFAULT 0,
    by_channel_mobile INTEGER NOT NULL DEFAULT 0,
    by_channel_email INTEGER NOT NULL DEFAULT 0,
    by_channel_phone INTEGER NOT NULL DEFAULT 0,
    by_channel_visit INTEGER NOT NULL DEFAULT 0,
    by_type_complaint INTEGER NOT NULL DEFAULT 0,
    by_type_suggestion INTEGER NOT NULL DEFAULT 0,
    by_type_compliment INTEGER NOT NULL DEFAULT 0,
    by_type_inquiry INTEGER NOT NULL DEFAULT 0,
    by_urgency_low INTEGER NOT NULL DEFAULT 0,
    by_urgency_normal INTEGER NOT NULL DEFAULT 0,
    by_urgency_high INTEGER NOT NULL DEFAULT 0,
    by_urgency_urgent INTEGER NOT NULL DEFAULT 0,
    avg_satisfaction_score DECIMAL(3,2) DEFAULT 0,
    avg_resolution_time_hours DECIMAL(5,2) DEFAULT 0,
    follow_up_required_count INTEGER NOT NULL DEFAULT 0,
    generated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. 콜센터 민원 테이블들
CREATE TABLE IF NOT EXISTS call_center_complaints (
    id TEXT PRIMARY KEY,
    received_at DATE NOT NULL,
    iso_week TEXT NOT NULL,
    call_id TEXT NOT NULL,
    customer_phone TEXT,
    customer_type TEXT NOT NULL CHECK (customer_type IN ('신규', '기존', 'VIP', '일반')),
    call_type TEXT NOT NULL CHECK (call_type IN ('인바운드', '아웃바운드')),
    call_duration_minutes INTEGER NOT NULL,
    wait_time_minutes INTEGER,
    agent_id TEXT NOT NULL,
    agent_team TEXT NOT NULL,
    call_start_time TIMESTAMP WITH TIME ZONE NOT NULL,
    call_end_time TIMESTAMP WITH TIME ZONE NOT NULL,
    complaint_category TEXT NOT NULL CHECK (complaint_category IN ('상품문의', '기술지원', '불만접수', '계정문의', '서비스신청')),
    complaint_subcategory TEXT NOT NULL,
    complaint_content TEXT NOT NULL,
    call_quality_score INTEGER CHECK (call_quality_score BETWEEN 1 AND 10),
    customer_satisfaction_rating INTEGER CHECK (customer_satisfaction_rating BETWEEN 1 AND 5),
    first_call_resolution BOOLEAN NOT NULL DEFAULT FALSE,
    escalated_to_supervisor BOOLEAN NOT NULL DEFAULT FALSE,
    callback_required BOOLEAN NOT NULL DEFAULT FALSE,
    callback_completed BOOLEAN,
    resolution_method TEXT NOT NULL CHECK (resolution_method IN ('즉시해결', '이메일안내', '방문안내', '후속통화', '타부서이관')),
    agent_notes TEXT,
    system_used TEXT,
    status TEXT NOT NULL CHECK (status IN ('접수', '진행중', '대기', '완료', '보류')),
    resolution_date DATE,
    uploaded_at TIMESTAMP WITH TIME ZONE NOT NULL,
    source_file_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS call_center_complaints_agg (
    iso_week TEXT PRIMARY KEY,
    total_calls INTEGER NOT NULL DEFAULT 0,
    total_complaints INTEGER NOT NULL DEFAULT 0,
    by_call_type_inbound INTEGER NOT NULL DEFAULT 0,
    by_call_type_outbound INTEGER NOT NULL DEFAULT 0,
    by_customer_type_new INTEGER NOT NULL DEFAULT 0,
    by_customer_type_existing INTEGER NOT NULL DEFAULT 0,
    by_customer_type_vip INTEGER NOT NULL DEFAULT 0,
    by_customer_type_general INTEGER NOT NULL DEFAULT 0,
    by_category_product_inquiry INTEGER NOT NULL DEFAULT 0,
    by_category_technical_support INTEGER NOT NULL DEFAULT 0,
    by_category_complaint INTEGER NOT NULL DEFAULT 0,
    by_category_account_inquiry INTEGER NOT NULL DEFAULT 0,
    by_category_service_request INTEGER NOT NULL DEFAULT 0,
    avg_call_duration_minutes DECIMAL(5,2) DEFAULT 0,
    avg_wait_time_minutes DECIMAL(5,2) DEFAULT 0,
    avg_quality_score DECIMAL(3,2) DEFAULT 0,
    avg_satisfaction_rating DECIMAL(3,2) DEFAULT 0,
    first_call_resolution_rate DECIMAL(5,2) DEFAULT 0,
    escalation_rate DECIMAL(5,2) DEFAULT 0,
    callback_rate DECIMAL(5,2) DEFAULT 0,
    generated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. 금감원 민원 테이블들
CREATE TABLE IF NOT EXISTS gov_complaints (
    id TEXT PRIMARY KEY,
    received_at DATE NOT NULL,
    iso_week TEXT NOT NULL,
    complaint_number TEXT,
    customer_type TEXT CHECK (customer_type IN ('개인', '법인', '기타')),
    complaint_channel TEXT CHECK (complaint_channel IN ('온라인', '방문', '전화', '우편', '팩스')),
    complaint_title TEXT NOT NULL,
    complaint_content TEXT NOT NULL,
    complaint_major_category TEXT NOT NULL,
    complaint_minor_category TEXT NOT NULL,
    complaint_sub_classification TEXT NOT NULL,
    financial_company TEXT,
    product_type TEXT,
    damage_amount DECIMAL(15,2),
    responsibility_type TEXT NOT NULL CHECK (responsibility_type IN ('귀책', '비귀책', '판단중')),
    responsible_department TEXT,
    pl_department_type TEXT NOT NULL CHECK (pl_department_type IN ('PL', 'Non-PL')),
    resolution_method TEXT CHECK (resolution_method IN ('조정', '중재', '안내', '이관', '기타')),
    resolution_status TEXT NOT NULL CHECK (resolution_status IN ('접수', '조사중', '처리중', '완료', '보류')),
    resolution_date DATE,
    resolution_days INTEGER,
    customer_satisfaction TEXT CHECK (customer_satisfaction IN ('매우만족', '만족', '보통', '불만족', '매우불만족')),
    follow_up_action TEXT,
    case_priority TEXT CHECK (case_priority IN ('긴급', '높음', '보통', '낮음')),
    related_law TEXT,
    uploaded_at TIMESTAMP WITH TIME ZONE NOT NULL,
    source_file_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS gov_complaints_agg (
    iso_week TEXT PRIMARY KEY,
    total_count INTEGER NOT NULL DEFAULT 0,
    by_responsibility_responsible INTEGER NOT NULL DEFAULT 0,
    by_responsibility_non_responsible INTEGER NOT NULL DEFAULT 0,
    by_responsibility_pending INTEGER NOT NULL DEFAULT 0,
    by_pl_type_pl INTEGER NOT NULL DEFAULT 0,
    by_pl_type_non_pl INTEGER NOT NULL DEFAULT 0,
    by_customer_type_individual INTEGER NOT NULL DEFAULT 0,
    by_customer_type_corporate INTEGER NOT NULL DEFAULT 0,
    by_customer_type_other INTEGER NOT NULL DEFAULT 0,
    by_channel_online INTEGER NOT NULL DEFAULT 0,
    by_channel_visit INTEGER NOT NULL DEFAULT 0,
    by_channel_phone INTEGER NOT NULL DEFAULT 0,
    by_channel_mail INTEGER NOT NULL DEFAULT 0,
    by_channel_fax INTEGER NOT NULL DEFAULT 0,
    by_priority_urgent INTEGER NOT NULL DEFAULT 0,
    by_priority_high INTEGER NOT NULL DEFAULT 0,
    by_priority_normal INTEGER NOT NULL DEFAULT 0,
    by_priority_low INTEGER NOT NULL DEFAULT 0,
    avg_resolution_days DECIMAL(5,2) DEFAULT 0,
    total_damage_amount DECIMAL(20,2) DEFAULT 0,
    generated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 인덱스 생성
CREATE INDEX IF NOT EXISTS idx_voc_complaints_iso_week ON voc_complaints(iso_week);
CREATE INDEX IF NOT EXISTS idx_voc_complaints_received_at ON voc_complaints(received_at);
CREATE INDEX IF NOT EXISTS idx_call_center_complaints_iso_week ON call_center_complaints(iso_week);
CREATE INDEX IF NOT EXISTS idx_call_center_complaints_received_at ON call_center_complaints(received_at);
CREATE INDEX IF NOT EXISTS idx_gov_complaints_iso_week ON gov_complaints(iso_week);
CREATE INDEX IF NOT EXISTS idx_gov_complaints_received_at ON gov_complaints(received_at);

-- RLS 정책 활성화 (모든 테이블)
ALTER TABLE voc_complaints ENABLE ROW LEVEL SECURITY;
ALTER TABLE voc_complaints_agg ENABLE ROW LEVEL SECURITY;
ALTER TABLE call_center_complaints ENABLE ROW LEVEL SECURITY;
ALTER TABLE call_center_complaints_agg ENABLE ROW LEVEL SECURITY;
ALTER TABLE gov_complaints ENABLE ROW LEVEL SECURITY;
ALTER TABLE gov_complaints_agg ENABLE ROW LEVEL SECURITY;

-- 읽기 정책 (모든 사용자)
CREATE POLICY "All complaints are viewable by everyone" ON voc_complaints FOR SELECT USING (true);
CREATE POLICY "All complaints agg are viewable by everyone" ON voc_complaints_agg FOR SELECT USING (true);
CREATE POLICY "Call center complaints are viewable by everyone" ON call_center_complaints FOR SELECT USING (true);
CREATE POLICY "Call center complaints agg are viewable by everyone" ON call_center_complaints_agg FOR SELECT USING (true);
CREATE POLICY "Gov complaints are viewable by everyone" ON gov_complaints FOR SELECT USING (true);
CREATE POLICY "Gov complaints agg are viewable by everyone" ON gov_complaints_agg FOR SELECT USING (true);

-- 쓰기 정책 (인증된 사용자만)
CREATE POLICY "Authenticated users can insert voc complaints" ON voc_complaints FOR INSERT WITH CHECK (true);
CREATE POLICY "Authenticated users can insert voc complaints agg" ON voc_complaints_agg FOR INSERT WITH CHECK (true);
CREATE POLICY "Authenticated users can insert call center complaints" ON call_center_complaints FOR INSERT WITH CHECK (true);
CREATE POLICY "Authenticated users can insert call center complaints agg" ON call_center_complaints_agg FOR INSERT WITH CHECK (true);
CREATE POLICY "Authenticated users can insert gov complaints" ON gov_complaints FOR INSERT WITH CHECK (true);
CREATE POLICY "Authenticated users can insert gov complaints agg" ON gov_complaints_agg FOR INSERT WITH CHECK (true);

-- 업데이트 정책
CREATE POLICY "Authenticated users can update voc complaints" ON voc_complaints FOR UPDATE USING (true);
CREATE POLICY "Authenticated users can update voc complaints agg" ON voc_complaints_agg FOR UPDATE USING (true);
CREATE POLICY "Authenticated users can update call center complaints" ON call_center_complaints FOR UPDATE USING (true);
CREATE POLICY "Authenticated users can update call center complaints agg" ON call_center_complaints_agg FOR UPDATE USING (true);
CREATE POLICY "Authenticated users can update gov complaints" ON gov_complaints FOR UPDATE USING (true);
CREATE POLICY "Authenticated users can update gov complaints agg" ON gov_complaints_agg FOR UPDATE USING (true); 