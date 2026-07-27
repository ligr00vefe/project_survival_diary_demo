import '../models.dart';

/// 주거 실거래 더미 데이터. **담당: 주거**
///
/// 이 파일은 주거 담당자만 수정한다. 다른 기능 담당자는 읽기만 한다.
/// - 소비처: `features/map/housing_region_page.dart`, `housing_deal_page.dart`,
///   `saving_map_page.dart`(featuredDeal)
class MockHousing {
  MockHousing._();

  // ── 지역 선택 3단계 옵션 ────────────────────────────────────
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

  // ── 지도 하단에 노출되는 대표 실거래 ────────────────────────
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

  // ── 실거래 목록 ────────────────────────────────────────────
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
}
