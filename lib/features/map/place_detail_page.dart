import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../data/models.dart';
import '../../shared/widgets/app_card.dart';

/// 절약 지도 > 장소 선택 → 장소 상세 정보.
class PlaceDetailPage extends StatelessWidget {
  const PlaceDetailPage({super.key, required this.place});

  final SavingPlace place;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(title: const Text('장소 상세')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: <Widget>[
          AppCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      width: 48,
                      height: 48,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: place.type.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        place.type.icon,
                        size: 22,
                        color: place.type.color,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(place.name, style: AppTextStyles.sectionTitle),
                          const SizedBox(height: 3),
                          Text(
                            place.type.label,
                            style: AppTextStyles.captionTiny,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _RatingRow(rating: place.rating),
              ],
            ),
          ),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              children: <Widget>[
                _InfoRow(
                  icon: Icons.place_outlined,
                  label: '주소',
                  value: place.address,
                ),
                _InfoRow(
                  icon: Icons.directions_walk,
                  label: '거리',
                  value: '${place.distanceKm}km',
                ),
                _InfoRow(
                  icon: Icons.payments_outlined,
                  label: '기본요금',
                  value: place.basePrice == 0
                      ? '무료'
                      : Formatters.won(place.basePrice),
                ),
                _InfoRow(
                  icon: Icons.schedule,
                  label: '운영시간',
                  value: place.openHours,
                ),
                _InfoRow(
                  icon: Icons.call_outlined,
                  label: '전화',
                  value: place.phone,
                  isLast: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        ...List<Widget>.generate(5, (int index) {
          final bool filled = index < rating.round();
          return Icon(
            filled ? Icons.star_rounded : Icons.star_border_rounded,
            size: 18,
            color: filled ? AppColors.warning : AppColors.border,
          );
        }),
        const SizedBox(width: 6),
        Text(
          rating.toStringAsFixed(1),
          style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 17, color: AppColors.textTertiary),
          const SizedBox(width: 10),
          SizedBox(
            width: 60,
            child: Text(label, style: AppTextStyles.caption),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
