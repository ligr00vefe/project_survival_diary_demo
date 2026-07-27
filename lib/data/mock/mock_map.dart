import '../models.dart';

/// 절약 지도 더미 데이터. **담당: 지도**
///
/// 이 파일은 지도 담당자만 수정한다. 다른 기능 담당자는 읽기만 한다.
/// - 소비처: `features/map/saving_map_page.dart`, `place_detail_page.dart`
/// - `offsetX`/`offsetY` 는 목업 지도(`map_canvas.dart`)용 0~1 비율 좌표다.
///   실제 지도 SDK로 교체하면 위경도로 바뀐다.
class MockMap {
  MockMap._();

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
}
