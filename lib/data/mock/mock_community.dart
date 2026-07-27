import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models.dart';

/// 커뮤니티 더미 데이터. **담당: 커뮤니티**
///
/// 이 파일은 커뮤니티 담당자만 수정한다. 다른 기능 담당자는 읽기만 한다.
/// - 소비처: `features/community/`
/// - `authorColor` / `thumbnailColors` 의 색 리터럴은 테마가 아니라 **데이터**다.
///   실서비스에서는 이미지 URL로 교체되므로 `AppColors` 로 옮기지 않는다.
class MockCommunity {
  MockCommunity._();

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
}
