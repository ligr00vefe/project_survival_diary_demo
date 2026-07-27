import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_housing.dart';
import '../../data/models.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/empty_state_view.dart';

/// 지역 선택 → 부동산 실거래 내역 목록.
/// 흐름도 [4. 주거 실거래 흐름]의 마지막 단계.
class HousingDealPage extends StatelessWidget {
  const HousingDealPage({super.key, this.region});

  final String? region;

  @override
  Widget build(BuildContext context) {
    const List<HousingDeal> deals = MockHousing.housingDeals;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(title: const Text('실거래 내역')),
      body: deals.isEmpty
          ? const EmptyStateView(
              message: '해당 지역의 실거래 데이터가 없어요',
              icon: Icons.apartment_outlined,
              description: '다른 지역을 선택해보세요.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
              children: <Widget>[
                _RegionHeader(region: region ?? '서울특별시 강남구 역삼동'),
                const SizedBox(height: 14),
                ...deals.map((HousingDeal deal) => _DealCard(deal: deal)),
              ],
            ),
    );
  }
}

class _RegionHeader extends StatelessWidget {
  const _RegionHeader({required this.region});

  final String region;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.place, size: 16, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              region,
              style: AppTextStyles.caption.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDeep,
              ),
            ),
          ),
          Text(
            '최근 3개월',
            style: AppTextStyles.captionTiny.copyWith(
              color: AppColors.primaryDeep,
            ),
          ),
        ],
      ),
    );
  }
}

class _DealCard extends StatelessWidget {
  const _DealCard({required this.deal});

  final HousingDeal deal;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  deal.buildingName,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(deal.dealType, style: AppTextStyles.captionTiny),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            '${deal.dong} · ${deal.lotNumber}',
            style: AppTextStyles.captionTiny,
          ),
          const SizedBox(height: 12),
          Text(
            deal.priceLabel,
            style: AppTextStyles.amount.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              _MetaChip(label: '거래일', value: deal.dealDate),
              const SizedBox(width: 8),
              _MetaChip(label: '전용', value: deal.areaLabel),
              const SizedBox(width: 8),
              _MetaChip(label: '층', value: deal.floorLabel),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surfaceAlt,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(label, style: AppTextStyles.captionTiny),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: AppTextStyles.captionTiny.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
