import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import 'models.dart';

/// 화면 확인용 더미 데이터.
/// 실제 API 연동 시 이 파일을 repository 구현으로 교체하면 된다.
class MockData {
  MockData._();

  static const String userName = '생존러';

  // ── 홈 대시보드 ──────────────────────────────────────────────
  static const BudgetSummary budget = BudgetSummary(
    dailyLimit: 35000,
    remaining: 23500,
    weeklySpent: 23500,
    weeklyLimit: 35000,
    daysLeft: 7,
    todaySpent: 11500,
    todaySaved: 8000,
    todaySpentDiff: 1500,
    todaySavedDiff: 2000,
    topCategory: ExpenseCategory.food,
    topCategoryAmount: 4500,
  );

  static const String savingTipTitle = '점심은 도시락으로!';
  static const String savingTipBody = '한 끼 5,000원 절약 가능해요.';

  static const List<int> presetLimits = <int>[
    20000,
    30000,
    35000,
    50000,
    70000,
  ];

  // ── 알림에서 감지된 결제 ──────────────────────────────────────
  static const List<DetectedExpense> detectedExpenses = <DetectedExpense>[
    DetectedExpense(
      id: 'd1',
      merchant: '스타벅스',
      amount: 5000,
      detectedAt: '오늘 10:32',
      category: ExpenseCategory.cafe,
      source: '신한카드 결제 알림',
    ),
    DetectedExpense(
      id: 'd2',
      merchant: 'GS25 역삼점',
      amount: 3800,
      detectedAt: '오늘 09:14',
      category: ExpenseCategory.food,
      source: '카카오페이 결제 알림',
    ),
    DetectedExpense(
      id: 'd3',
      merchant: '서울교통공사',
      amount: 1400,
      detectedAt: '오늘 08:41',
      category: ExpenseCategory.transport,
      source: '알뜰교통카드 알림',
    ),
  ];

  // ── 오늘의 지출 내역 ─────────────────────────────────────────
  static final List<Expense> todayExpenses = <Expense>[
    Expense(
      id: 'e1',
      title: '편의점 삼각김밥',
      amount: 4500,
      category: ExpenseCategory.food,
      date: DateTime(2024, 5, 12),
      memo: '아침 대용',
    ),
    Expense(
      id: 'e2',
      title: '아메리카노',
      amount: 4100,
      category: ExpenseCategory.cafe,
      date: DateTime(2024, 5, 12),
    ),
    Expense(
      id: 'e3',
      title: '지하철 왕복',
      amount: 2800,
      category: ExpenseCategory.transport,
      date: DateTime(2024, 5, 12),
    ),
    Expense(
      id: 'e4',
      title: '생필품 구매',
      amount: 100,
      category: ExpenseCategory.shopping,
      date: DateTime(2024, 5, 12),
    ),
  ];

  // ── 지출 통계 ───────────────────────────────────────────────
  static const int monthlyTotal = 156800;
  static const int monthlyDiffPercent = 12;

  /// 상단 카드의 미니 라인 차트 데이터(일자별 누적 추이).
  static const List<double> monthlyTrend = <double>[
    12, 18, 15, 24, 30, 27, 38, 44, 41, 52, 60, 72,
  ];

  static const List<CategoryStat> categoryStats = <CategoryStat>[
    CategoryStat(
      category: ExpenseCategory.food,
      amount: 48200,
      ratio: 0.307,
    ),
    CategoryStat(
      category: ExpenseCategory.cafe,
      amount: 24500,
      ratio: 0.156,
    ),
    CategoryStat(
      category: ExpenseCategory.transport,
      amount: 22300,
      ratio: 0.142,
    ),
    CategoryStat(
      category: ExpenseCategory.shopping,
      amount: 19800,
      ratio: 0.126,
    ),
    CategoryStat(
      category: ExpenseCategory.etc,
      amount: 41900,
      ratio: 0.269,
    ),
  ];

  static const List<MonthlyCompare> monthlyCompare = <MonthlyCompare>[
    MonthlyCompare(
      category: ExpenseCategory.food,
      previous: 41000,
      current: 68000,
    ),
    MonthlyCompare(
      category: ExpenseCategory.cafe,
      previous: 21000,
      current: 32000,
    ),
    MonthlyCompare(
      category: ExpenseCategory.transport,
      previous: 24000,
      current: 30000,
    ),
    MonthlyCompare(
      category: ExpenseCategory.shopping,
      previous: 18000,
      current: 20000,
    ),
    MonthlyCompare(
      category: ExpenseCategory.etc,
      previous: 44000,
      current: 26000,
    ),
  ];

  // ── 청년 정책 ───────────────────────────────────────────────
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

  // ── 절약 지도 ───────────────────────────────────────────────
  static const List<String> placeSortOptions = <String>['거리순', '가격순'];

  static const List<SavingPlace> places = <SavingPlace>[
    SavingPlace(
      id: 'pl1',
      name: '역삼 착한백반',
      type: PlaceType.goodPrice,
      address: '서울 강남구 역삼동 679-1',
      distanceKm: 0.4,
      basePrice: 6000,
      rating: 4.6,
      openHours: '매일 10:00 - 21:00',
      phone: '02-123-4567',
      offsetX: 0.22,
      offsetY: 0.28,
    ),
    SavingPlace(
      id: 'pl2',
      name: '역삼동 주민센터',
      type: PlaceType.publicFacility,
      address: '서울 강남구 역삼동 720-11',
      distanceKm: 0.7,
      basePrice: 0,
      rating: 4.3,
      openHours: '평일 09:00 - 18:00',
      phone: '02-3423-5555',
      offsetX: 0.62,
      offsetY: 0.36,
    ),
    SavingPlace(
      id: 'pl3',
      name: '강남구 공영주차장',
      type: PlaceType.publicParking,
      address: '서울 강남구 역삼동 812-3',
      distanceKm: 0.9,
      basePrice: 1000,
      rating: 4.1,
      openHours: '24시간 운영',
      phone: '02-3423-7788',
      offsetX: 0.35,
      offsetY: 0.62,
    ),
    SavingPlace(
      id: 'pl4',
      name: '테헤란 가성비 국수',
      type: PlaceType.goodPrice,
      address: '서울 강남구 역삼동 741-2',
      distanceKm: 1.1,
      basePrice: 5500,
      rating: 4.4,
      openHours: '매일 11:00 - 20:00',
      phone: '02-556-1212',
      offsetX: 0.78,
      offsetY: 0.22,
    ),
    SavingPlace(
      id: 'pl5',
      name: '강남 청년센터',
      type: PlaceType.publicFacility,
      address: '서울 강남구 역삼동 830-5',
      distanceKm: 1.5,
      basePrice: 0,
      rating: 4.7,
      openHours: '평일 10:00 - 20:00',
      phone: '02-2222-3333',
      offsetX: 0.84,
      offsetY: 0.58,
    ),
    SavingPlace(
      id: 'pl6',
      name: '역삼 노상 공영주차장',
      type: PlaceType.publicParking,
      address: '서울 강남구 역삼동 655-9',
      distanceKm: 1.8,
      basePrice: 800,
      rating: 3.9,
      openHours: '평일 08:00 - 22:00',
      phone: '02-3423-9999',
      offsetX: 0.18,
      offsetY: 0.78,
    ),
  ];

  // ── 주거 실거래 ─────────────────────────────────────────────
  static const List<String> sidoOptions = <String>[
    '서울특별시',
    '경기도',
    '인천광역시',
  ];
  static const List<String> sigunguOptions = <String>[
    '강남구',
    '서초구',
    '송파구',
    '마포구',
  ];
  static const List<String> dongOptions = <String>[
    '역삼동',
    '삼성동',
    '논현동',
    '대치동',
  ];

  static const HousingDeal featuredDeal = HousingDeal(
    id: 'h0',
    buildingName: '역삼동 주민센터 부근',
    dong: '아파트',
    lotNumber: '역삼동 679-1',
    dealDate: '2024.04.18',
    priceLabel: '84,000만원',
    areaLabel: '84.98㎡',
    floorLabel: '12/20층',
    dealType: '매매',
  );

  static const List<HousingDeal> housingDeals = <HousingDeal>[
    HousingDeal(
      id: 'h1',
      buildingName: '역삼래미안',
      dong: '아파트',
      lotNumber: '역삼동 679-1',
      dealDate: '2024.04.18',
      priceLabel: '84,000만원',
      areaLabel: '84.98㎡',
      floorLabel: '12/20층',
      dealType: '매매',
    ),
    HousingDeal(
      id: 'h2',
      buildingName: '역삼푸르지오',
      dong: '아파트',
      lotNumber: '역삼동 720-5',
      dealDate: '2024.04.11',
      priceLabel: '보증금 20,000 / 월 85만원',
      areaLabel: '59.92㎡',
      floorLabel: '7/15층',
      dealType: '월세',
    ),
    HousingDeal(
      id: 'h3',
      buildingName: '역삼동 하이빌',
      dong: '오피스텔',
      lotNumber: '역삼동 812-3',
      dealDate: '2024.04.02',
      priceLabel: '보증금 32,000만원',
      areaLabel: '44.10㎡',
      floorLabel: '5/12층',
      dealType: '전세',
    ),
    HousingDeal(
      id: 'h4',
      buildingName: '역삼 센트럴빌',
      dong: '빌라',
      lotNumber: '역삼동 655-9',
      dealDate: '2024.03.27',
      priceLabel: '38,500만원',
      areaLabel: '52.30㎡',
      floorLabel: '3/5층',
      dealType: '매매',
    ),
  ];

  // ── 커뮤니티 ────────────────────────────────────────────────
  static const List<String> communityTabs = <String>['인기', '최신', '팔로잉'];
  static const List<String> postCategories = <String>[
    '절약팁',
    '자취생활',
    '정책정보',
    '질문',
    '자유',
  ];

  static const List<CommunityPost> posts = <CommunityPost>[
    CommunityPost(
      id: 'c1',
      author: '절약왕생존러',
      authorEmoji: '🐷',
      authorColor: AppColors.primarySoft,
      timeAgo: '2시간 전',
      title: '도시락으로 한 달 10만원 절약 성공! 💪',
      body: '점심 도시락 챙기기만으로도 한 달에 10만원은 거뜬히 아낄 수 있더라구요. '
          '간단한 제 레시피도 공유할게요 😊',
      hashtags: <String>['#도시락', '#식비절약', '#자취생팁'],
      likeCount: 42,
      commentCount: 15,
      category: '절약팁',
      thumbnailColors: <Color>[Color(0xFFFFE2D1), Color(0xFFDDEFE0)],
    ),
    CommunityPost(
      id: 'c2',
      author: '오늘도절약중',
      authorEmoji: '🐸',
      authorColor: Color(0xFFE3F4E7),
      timeAgo: '5시간 전',
      title: '알뜰교통카드로 교통비 반값!',
      body: '알뜰교통카드 쓰니 교통비가 확 줄었어요. 신청 방법도 생각보다 쉬워요!',
      hashtags: <String>['#알뜰교통카드', '#교통비절약'],
      likeCount: 28,
      commentCount: 7,
      category: '절약팁',
    ),
    CommunityPost(
      id: 'c3',
      author: '행복한소비자',
      authorEmoji: '🦊',
      authorColor: Color(0xFFFFF0DC),
      timeAgo: '1일 전',
      title: '착한가격업소 리스트 공유해요~',
      body: '강남 근처 6천원 이하 백반집만 모아봤습니다. 지도에서 안 잡히는 곳도 있어요!',
      hashtags: <String>['#착한가격업소', '#강남맛집'],
      likeCount: 63,
      commentCount: 21,
      category: '자취생활',
    ),
    CommunityPost(
      id: 'c4',
      author: '월세탈출각',
      authorEmoji: '🐰',
      authorColor: Color(0xFFF3E8FF),
      timeAgo: '2일 전',
      title: '청년 월세 지원 신청 후기 남겨요',
      body: '서류 준비가 제일 까다로웠는데 순서대로 정리해두니 30분이면 끝나네요.',
      hashtags: <String>['#청년월세지원', '#정책후기'],
      likeCount: 88,
      commentCount: 34,
      category: '정책정보',
    ),
  ];

  // ── 알림 ────────────────────────────────────────────────────
  static const List<AppNotification> notifications = <AppNotification>[
    AppNotification(
      id: 'n1',
      title: '결제 내역이 감지되었어요',
      message: '스타벅스 5,000원 · 지출 등록이 필요해요',
      timeAgo: '10분 전',
      icon: Icons.notifications_active,
      iconColor: AppColors.primary,
      isUnread: true,
    ),
    AppNotification(
      id: 'n2',
      title: '예산 한도 임박 알림',
      message: '이번 주 예산의 67%를 사용했어요',
      timeAgo: '1시간 전',
      icon: Icons.warning_amber_rounded,
      iconColor: AppColors.danger,
      isUnread: true,
    ),
    AppNotification(
      id: 'n3',
      title: '마감 임박 정책',
      message: '청년내일저축계좌 신청이 2주 남았어요',
      timeAgo: '어제',
      icon: Icons.campaign_outlined,
      iconColor: AppColors.warning,
      isUnread: false,
    ),
    AppNotification(
      id: 'n4',
      title: '이번 달 절약 리포트',
      message: '지난달보다 12% 더 썼어요. 개선 포인트를 확인해보세요',
      timeAgo: '3일 전',
      icon: Icons.insights_outlined,
      iconColor: AppColors.info,
      isUnread: false,
    ),
  ];
}
