import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_policy.dart';
import '../../data/models.dart';
import '../../shared/widgets/empty_state_view.dart';
import '../../shared/widgets/option_picker_sheet.dart';
import '../../shared/widgets/pill_chip.dart';
import '../root/root_shell.dart';
import 'widgets/policy_card.dart';

/// 4번 화면 — 청년 정책 추천 (하단 네비 "정책" 탭).
/// 흐름도 [2. 청년정책 흐름] 담당.
class PolicyListPage extends StatefulWidget {
  const PolicyListPage({super.key});

  @override
  State<PolicyListPage> createState() => _PolicyListPageState();
}

class _PolicyListPageState extends State<PolicyListPage> {
  String _age = '19-34세';
  String _region = '서울특별시';
  String _employment = '미취업';
  String _sort = '최신순';

  /// 흐름도의 "관심 없음" 처리로 제외된 정책 id.
  final Set<String> _excludedIds = <String>{};

  List<Policy> get _visiblePolicies => MockPolicy.policies
      .where((Policy p) => !_excludedIds.contains(p.id))
      .toList();

  Future<void> _pickFilter({
    required String title,
    required List<String> options,
    required String current,
    required ValueChanged<String> onPicked,
  }) async {
    final String? picked = await OptionPickerSheet.show(
      context,
      title: title,
      options: options,
      selected: current,
    );
    if (picked != null) setState(() => onPicked(picked));
  }

  @override
  Widget build(BuildContext context) {
    final List<Policy> policies = _visiblePolicies;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => RootShell.goToTab(context, 0),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        ),
        title: const Text('정책 추천'),
      ),
      body: Column(
        children: <Widget>[
          _FilterBar(
            age: _age,
            region: _region,
            employment: _employment,
            onAgeTap: () => _pickFilter(
              title: '나이',
              options: MockPolicy.ageOptions,
              current: _age,
              onPicked: (String v) => _age = v,
            ),
            onRegionTap: () => _pickFilter(
              title: '지역',
              options: MockPolicy.regionOptions,
              current: _region,
              onPicked: (String v) => _region = v,
            ),
            onEmploymentTap: () => _pickFilter(
              title: '취업 상태',
              options: MockPolicy.employmentOptions,
              current: _employment,
              onPicked: (String v) => _employment = v,
            ),
          ),
          Expanded(
            child: policies.isEmpty
                ? const EmptyStateView(
                    message: '조건에 맞는 정책이 없어요',
                    icon: Icons.inbox_outlined,
                    description: '필터를 바꾸거나 제외한 정책을 다시 확인해보세요.',
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text(
                            '맞춤 정책 ${policies.length}개',
                            style: AppTextStyles.sectionTitle,
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () => _pickFilter(
                              title: '정렬 기준',
                              options: MockPolicy.policySortOptions,
                              current: _sort,
                              onPicked: (String v) => _sort = v,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            child: Row(
                              children: <Widget>[
                                Text(_sort, style: AppTextStyles.caption),
                                const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 16,
                                  color: AppColors.textTertiary,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...policies.map(
                        (Policy policy) => PolicyCard(
                          policy: policy,
                          onTap: () => Navigator.of(context).pushNamed(
                            AppRoutes.policyDetail,
                            arguments: policy,
                          ),
                          onNotInterested: () => _excludePolicy(policy),
                        ),
                      ),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: () {},
                        child: const Text('더 많은 정책 보기'),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  void _excludePolicy(Policy policy) {
    setState(() => _excludedIds.add(policy.id));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('해당 정책은 추천 목록에서 제외됩니다.'),
          action: SnackBarAction(
            label: '실행취소',
            onPressed: () => setState(() => _excludedIds.remove(policy.id)),
          ),
        ),
      );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.age,
    required this.region,
    required this.employment,
    required this.onAgeTap,
    required this.onRegionTap,
    required this.onEmploymentTap,
  });

  final String age;
  final String region;
  final String employment;
  final VoidCallback onAgeTap;
  final VoidCallback onRegionTap;
  final VoidCallback onEmploymentTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            LabeledFilterChip(
              label: '나이',
              value: age,
              highlighted: true,
              onTap: onAgeTap,
            ),
            const SizedBox(width: 14),
            LabeledFilterChip(
              label: '지역',
              value: region,
              highlighted: false,
              onTap: onRegionTap,
            ),
            const SizedBox(width: 14),
            LabeledFilterChip(
              label: '상태',
              value: employment,
              highlighted: true,
              onTap: onEmploymentTap,
            ),
          ],
        ),
      ),
    );
  }
}
