import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models.dart';

/// 지도 하단에 뜨는 카드의 공통 껍데기.
class MapBottomSheetCard extends StatelessWidget {
  const MapBottomSheetCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// 지도 기본 상태에서 노출되는 주변 부동산 실거래 요약.
/// 흐름도 [4. 주거 실거래 흐름]의 진입점.
class HousingPreviewCard extends StatelessWidget {
  const HousingPreviewCard({
    super.key,
    required this.deal,
    required this.onDetailTap,
  });

  final HousingDeal deal;
  final VoidCallback onDetailTap;

  @override
  Widget build(BuildContext context) {
    return MapBottomSheetCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  deal.buildingName,
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Text('거래 정보', style: AppTextStyles.captionTiny),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('${deal.dong} · ${deal.lotNumber}', style: AppTextStyles.caption),
          const SizedBox(height: 12),
          _DealRow(label: '최근거래', value: deal.dealDate),
          _DealRow(label: '거래가', value: deal.priceLabel),
          _DealRow(label: '전용면적', value: deal.areaLabel),
          _DealRow(label: '층/총층', value: deal.floorLabel),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: onDetailTap,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
              foregroundColor: AppColors.textPrimary,
              side: const BorderSide(color: AppColors.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              '자세히 보기',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// 핀을 선택했을 때 노출되는 장소 요약.
class PlaceSummaryCard extends StatelessWidget {
  const PlaceSummaryCard({
    super.key,
    required this.place,
    required this.onDetailTap,
    required this.onClose,
  });

  final SavingPlace place;
  final VoidCallback onDetailTap;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return MapBottomSheetCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: place.type.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(place.type.icon, size: 17, color: place.type.color),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(place.name, style: AppTextStyles.sectionTitle),
                    const SizedBox(height: 2),
                    Text(place.type.label, style: AppTextStyles.captionTiny),
                  ],
                ),
              ),
              IconButton(
                onPressed: onClose,
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _DealRow(label: '거리', value: '${place.distanceKm}km'),
          _DealRow(
            label: '기본요금',
            value: place.basePrice == 0
                ? '무료'
                : Formatters.won(place.basePrice),
          ),
          _DealRow(label: '운영시간', value: place.openHours),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: onDetailTap,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
            ),
            child: const Text('자세히 보기'),
          ),
        ],
      ),
    );
  }
}

class _DealRow extends StatelessWidget {
  const _DealRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 64,
            child: Text(label, style: AppTextStyles.caption),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: AppTextStyles.caption.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
