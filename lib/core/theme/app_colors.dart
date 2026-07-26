import 'package:flutter/material.dart';

/// 생존일기 서비스 전역 컬러 팔레트.
/// 신규 색상이 필요하면 화면 파일이 아니라 여기에 추가한다.
class AppColors {
  AppColors._();

  // 브랜드
  static const Color primary = Color(0xFF17A67C);
  static const Color primaryDark = Color(0xFF0E8763);
  static const Color primaryDeep = Color(0xFF0B6B4F);
  static const Color primarySoft = Color(0xFFE6F5EF);

  // 배경 / 표면
  static const Color scaffold = Color(0xFFF6F7F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF7F8F9);
  static const Color border = Color(0xFFECEEF0);
  static const Color divider = Color(0xFFF1F2F4);

  // 텍스트
  static const Color textPrimary = Color(0xFF1A1D1F);
  static const Color textSecondary = Color(0xFF6F767E);
  static const Color textTertiary = Color(0xFF9EA3A8);

  // 상태
  static const Color danger = Color(0xFFE5484D);
  static const Color dangerSoft = Color(0xFFFDECEC);
  static const Color warning = Color(0xFFF5A524);
  static const Color warningSoft = Color(0xFFFFF6E5);
  static const Color info = Color(0xFF3E9AE0);

  // 지출 카테고리
  static const Color categoryFood = Color(0xFFFF6B6B);
  static const Color categoryCafe = Color(0xFFEE6C9C);
  static const Color categoryTransport = Color(0xFF3FA9D8);
  static const Color categoryShopping = Color(0xFFFFC145);
  static const Color categoryEtc = Color(0xFF9EA3A8);

  // 지도 핀
  static const Color pinGoodPrice = Color(0xFF17A67C);
  static const Color pinPublic = Color(0xFFFFC145);
  static const Color pinParking = Color(0xFF3FA9D8);
}
