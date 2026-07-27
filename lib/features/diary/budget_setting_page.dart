import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../data/mock/mock_diary.dart';
import '../../data/mock/mock_home.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/pill_chip.dart';

/// 홈 > 예산 카드 탭 → "오늘 사용 가능 금액 설정".
/// 흐름도 [1. 절약 일기 흐름]의 한도 설정 단계.
class BudgetSettingPage extends StatefulWidget {
  const BudgetSettingPage({super.key});

  @override
  State<BudgetSettingPage> createState() => _BudgetSettingPageState();
}

class _BudgetSettingPageState extends State<BudgetSettingPage> {
  late final TextEditingController _controller = TextEditingController(
    text: Formatters.number(MockHome.budget.dailyLimit),
  );
  int _selectedPreset = MockHome.budget.dailyLimit;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyPreset(int value) {
    setState(() {
      _selectedPreset = value;
      _controller.text = Formatters.number(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(title: const Text('사용 가능 금액 설정')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('하루에 얼마까지 쓸까요?', style: AppTextStyles.title),
            const SizedBox(height: 6),
            const Text(
              '설정한 한도를 기준으로 남은 금액과 경고 알림이 계산돼요.',
              style: AppTextStyles.bodyMuted,
            ),
            const SizedBox(height: 22),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.right,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                      ),
                      style: AppTextStyles.title,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text('원', style: AppTextStyles.title),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: MockDiary.presetLimits.map((int value) {
                return PillChip(
                  label: Formatters.won(value),
                  selected: value == _selectedPreset,
                  onTap: () => _applyPreset(value),
                );
              }).toList(),
            ),
            const SizedBox(height: 26),
            const _GuideCard(),
            const SizedBox(height: 26),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('저장'),
            ),
          ],
        ),
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '이렇게 계산돼요',
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDeep,
            ),
          ),
          const SizedBox(height: 8),
          const _GuideRow(text: '한도 - 오늘 지출 = 남은 금액'),
          const _GuideRow(text: '한도의 60% 사용 시 "한도 임박" 알림'),
          const _GuideRow(text: '한도 초과 시 "한도 초과" 경고 배너 노출'),
        ],
      ),
    );
  }
}

class _GuideRow extends StatelessWidget {
  const _GuideRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('· ', style: AppTextStyles.caption),
          Expanded(child: Text(text, style: AppTextStyles.caption)),
        ],
      ),
    );
  }
}
