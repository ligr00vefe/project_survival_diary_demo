import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_housing.dart';

/// 절약 지도 > 주거지 선택 → 지역 선택.
/// 흐름도 [4. 주거 실거래 흐름]의 "지역 선택" 단계.
class HousingRegionPage extends StatefulWidget {
  const HousingRegionPage({super.key});

  @override
  State<HousingRegionPage> createState() => _HousingRegionPageState();
}

class _HousingRegionPageState extends State<HousingRegionPage> {
  String? _sido;
  String? _sigungu;
  String? _dong;

  bool get _canSearch => _sido != null && _sigungu != null && _dong != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(title: const Text('부동산 실거래 조회')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('어느 지역을 볼까요?', style: AppTextStyles.title),
            const SizedBox(height: 6),
            const Text(
              '지역을 선택하면 최근 실거래 내역과 시세 정보를 보여드려요.',
              style: AppTextStyles.bodyMuted,
            ),
            const SizedBox(height: 24),
            _RegionDropdown(
              hint: '시 / 도 선택',
              value: _sido,
              options: MockHousing.sidoOptions,
              onChanged: (String? value) => setState(() {
                _sido = value;
                _sigungu = null;
                _dong = null;
              }),
            ),
            const SizedBox(height: 10),
            _RegionDropdown(
              hint: '시 / 군 / 구 선택',
              value: _sigungu,
              options: MockHousing.sigunguOptions,
              enabled: _sido != null,
              onChanged: (String? value) => setState(() {
                _sigungu = value;
                _dong = null;
              }),
            ),
            const SizedBox(height: 10),
            _RegionDropdown(
              hint: '읍 / 면 / 동 선택',
              value: _dong,
              options: MockHousing.dongOptions,
              enabled: _sigungu != null,
              onChanged: (String? value) => setState(() => _dong = value),
            ),
            const SizedBox(height: 12),
            if (!_canSearch)
              const Row(
                children: <Widget>[
                  Icon(
                    Icons.info_outline,
                    size: 14,
                    color: AppColors.textTertiary,
                  ),
                  SizedBox(width: 6),
                  Text('지역을 모두 선택해주세요.', style: AppTextStyles.captionTiny),
                ],
              ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _canSearch
                  ? () => Navigator.of(context).pushNamed(
                        AppRoutes.housingDeal,
                        arguments: '$_sido $_sigungu $_dong',
                      )
                  : null,
              child: const Text('실거래 내역 조회'),
            ),
          ],
        ),
      ),
    );
  }
}

class _RegionDropdown extends StatelessWidget {
  const _RegionDropdown({
    required this.hint,
    required this.value,
    required this.options,
    required this.onChanged,
    this.enabled = true,
  });

  final String hint;
  final String? value;
  final List<String> options;
  final ValueChanged<String?> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: enabled ? AppColors.surface : AppColors.surfaceAlt,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: AppTextStyles.body.copyWith(color: AppColors.textTertiary),
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textTertiary,
          ),
          style: AppTextStyles.body,
          borderRadius: BorderRadius.circular(12),
          onChanged: enabled ? onChanged : null,
          items: options.map((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(option, style: AppTextStyles.body),
            );
          }).toList(),
        ),
      ),
    );
  }
}
