import '../models.dart';

/// 절약 일기(지출 등록·통계) 더미 데이터. **담당: 일기**
///
/// 이 파일은 일기 담당자만 수정한다. 다른 기능 담당자는 읽기만 한다.
/// - 소비처: `features/diary/`, `features/home/daily_summary_page.dart`(todayExpenses)
class MockDiary {
  MockDiary._();

  // ── 예산 설정 프리셋 ────────────────────────────────────────
  static const List<int> presetLimits = <int>[
    20000,
    30000,
    35000,
    50000,
    70000,
  ];

  // ── 알림에서 감지된 결제 ─────────────────────────────────────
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

  // ── 오늘의 지출 내역 ────────────────────────────────────────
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

  // ── 지출 통계 ──────────────────────────────────────────────
  static const int monthlyTotal = 156800;
  static const int monthlyDiffPercent = 12;

  /// 상단 카드의 미니 라인 차트 데이터(일자별 누적 추이).
  static const List<double> monthlyTrend = <double>[
    12, 18, 15, 24, 30, 27, 38, 44, 41, 52, 60, 72 //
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
}
