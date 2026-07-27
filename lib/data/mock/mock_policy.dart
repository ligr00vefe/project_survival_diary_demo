import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models.dart';

/// 청년 정책 더미 데이터. **담당: 정책**
///
/// 이 파일은 정책 담당자만 수정한다. 다른 기능 담당자는 읽기만 한다.
/// - 소비처: `features/policy/`
class MockPolicy {
  MockPolicy._();

  // ── 필터 옵션 ──────────────────────────────────────────────
  static const List<String> ageOptions = <String>[
    '19-24세',
    '19-34세',
    '25-34세',
    '35-39세',
  ];
  static const List<String> regionOptions = <String>[
    '서울특별시',
    '경기도',
    '인천광역시',
    '부산광역시',
  ];
  static const List<String> employmentOptions = <String>[
    '미취업',
    '재직중',
    '프리랜서',
    '학생',
  ];
  static const List<String> policySortOptions = <String>[
    '최신순',
    '마감임박순',
    '지원금액순',
  ];

  // ── 정책 목록 ──────────────────────────────────────────────
  static const List<Policy> policies = <Policy>[
    Policy(
      id: 'p1',
      title: '청년 월세 한시 특별지원',
      summary: '월 최대 20만원씩 12개월 지원',
      expectedAmountLabel: '240만원',
      deadline: '2024.06.30',
      tag: '주거',
      icon: Icons.home_work,
      iconColor: AppColors.categoryFood,
      organization: '국토교통부',
      target: '만 19~34세 무주택 청년 (보증금 5천만원 이하, 월세 60만원 이하)',
      applyMethod: '복지로 온라인 신청 또는 거주지 행정복지센터 방문 신청',
      documents: <String>[
        '임대차계약서 사본',
        '월세 이체 증빙 서류',
        '가족관계증명서',
        '통장 사본',
      ],
    ),
    Policy(
      id: 'p2',
      title: '청년 구직활동 지원금',
      summary: '구직활동 비용 최대 50만원 지원',
      expectedAmountLabel: '50만원',
      deadline: '2024.07.15',
      tag: '취업',
      icon: Icons.work_outline,
      iconColor: AppColors.categoryTransport,
      organization: '고용노동부',
      target: '만 18~34세 미취업 청년 (중위소득 120% 이하)',
      applyMethod: '워크넷 회원가입 후 온라인 신청',
      documents: <String>[
        '신분증 사본',
        '건강보험 자격득실확인서',
        '구직활동 계획서',
      ],
    ),
    Policy(
      id: 'p3',
      title: '청년내일저축계좌',
      summary: '매월 10만원 저축 시 최대 30만원 매칭',
      expectedAmountLabel: '360만원',
      deadline: '2024.06.10',
      tag: '금융',
      icon: Icons.savings_outlined,
      iconColor: AppColors.categoryShopping,
      organization: '보건복지부',
      target: '만 19~34세 근로 중인 저소득 청년 (중위소득 100% 이하)',
      applyMethod: '거주지 행정복지센터 방문 신청 또는 복지로 온라인 신청',
      documents: <String>[
        '재직증명서 또는 사업자등록증',
        '소득 증빙 서류',
        '저축계좌 사본',
      ],
    ),
    Policy(
      id: 'p4',
      title: '청년 문화예술패스',
      summary: '공연·전시 관람비 연 15만원 지원',
      expectedAmountLabel: '15만원',
      deadline: '2024.08.31',
      tag: '문화',
      icon: Icons.confirmation_number_outlined,
      iconColor: AppColors.categoryCafe,
      organization: '문화체육관광부',
      target: '만 19세 청년 (연 1회 지원)',
      applyMethod: '문화포털 온라인 신청',
      documents: <String>['신분증 사본'],
    ),
    Policy(
      id: 'p5',
      title: '청년 교통비 지원사업',
      summary: '대중교통 이용액의 20% 마일리지 환급',
      expectedAmountLabel: '연 12만원',
      deadline: '2024.09.30',
      tag: '교통',
      icon: Icons.directions_transit,
      iconColor: AppColors.primary,
      organization: '지방자치단체',
      target: '만 19~34세 대중교통 이용 청년',
      applyMethod: '알뜰교통카드 앱에서 신청',
      documents: <String>['알뜰교통카드 발급', '주민등록등본'],
    ),
  ];
}
