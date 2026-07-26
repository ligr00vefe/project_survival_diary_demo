import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/models.dart';
import '../../shared/widgets/app_card.dart';

/// 정책 목록 > 카드 탭 → 정책 상세.
class PolicyDetailPage extends StatelessWidget {
  const PolicyDetailPage({super.key, required this.policy});

  final Policy policy;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(title: const Text('정책 상세')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: <Widget>[
          _HeaderCard(policy: policy),
          const SizedBox(height: 14),
          _InfoSection(
            title: '지원 대상',
            child: Text(policy.target, style: AppTextStyles.body),
          ),
          const SizedBox(height: 10),
          _InfoSection(
            title: '주관 기관',
            child: Text(policy.organization, style: AppTextStyles.body),
          ),
          const SizedBox(height: 10),
          _InfoSection(
            title: '신청 방법',
            child: Text(policy.applyMethod, style: AppTextStyles.body),
          ),
          const SizedBox(height: 10),
          _InfoSection(
            title: '제출 서류',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: policy.documents.map((String doc) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Icon(
                        Icons.check_circle,
                        size: 15,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(doc, style: AppTextStyles.body)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _DetailBottomBar(
        onNotInterested: () {
          final ScaffoldMessengerState messenger =
              ScaffoldMessenger.of(context);
          Navigator.of(context).pop();
          messenger.showSnackBar(
            const SnackBar(content: Text('해당 정책은 추천 목록에서 제외됩니다.')),
          );
        },
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.policy});

  final Policy policy;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: policy.iconColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(policy.icon, size: 22, color: policy.iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        policy.tag,
                        style: AppTextStyles.captionTiny.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDeep,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(policy.title, style: AppTextStyles.sectionTitle),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(policy.summary, style: AppTextStyles.bodyMuted),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: _KeyValue(
                  label: '지원 예상 금액',
                  value: policy.expectedAmountLabel,
                  valueColor: AppColors.primary,
                ),
              ),
              Expanded(
                child: _KeyValue(
                  label: '신청 마감',
                  value: policy.deadline,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KeyValue extends StatelessWidget {
  const _KeyValue({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label, style: AppTextStyles.captionTiny),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.amount.copyWith(color: valueColor),
        ),
      ],
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: AppTextStyles.sectionTitle),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _DetailBottomBar extends StatelessWidget {
  const _DetailBottomBar({required this.onNotInterested});

  final VoidCallback onNotInterested;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton(
                onPressed: onNotInterested,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  foregroundColor: AppColors.textSecondary,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('관심 없음'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: FilledButton(
                onPressed: () {},
                child: const Text('신청 안내 보기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
