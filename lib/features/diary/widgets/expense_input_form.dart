import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models.dart';
import 'category_selector.dart';

/// 지출 직접 입력 폼 (카테고리 / 내용 / 금액 / 날짜 / 메모).
/// "자동 등록" 탭과 "직접 입력" 탭이 함께 사용한다.
class ExpenseInputForm extends StatefulWidget {
  const ExpenseInputForm({super.key, this.showSectionTitle = true});

  final bool showSectionTitle;

  @override
  State<ExpenseInputForm> createState() => _ExpenseInputFormState();
}

class _ExpenseInputFormState extends State<ExpenseInputForm> {
  ExpenseCategory _category = ExpenseCategory.cafe;
  DateTime _date = DateTime(2024, 5, 12);

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _memoController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _date = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (widget.showSectionTitle) ...<Widget>[
          const Text('직접 입력하기', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 12),
        ],
        CategorySelector(
          selected: _category,
          onChanged: (ExpenseCategory value) =>
              setState(() => _category = value),
        ),
        const SizedBox(height: 16),
        _FieldBox(
          child: Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    hintText: '내용을 입력해주세요',
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: AppTextStyles.body,
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 110,
                child: TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.right,
                  decoration: const InputDecoration(
                    hintText: '0원',
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _FieldBox(
          onTap: _pickDate,
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  Formatters.dateWithWeekday(_date),
                  style: AppTextStyles.body,
                ),
              ),
              const Icon(
                Icons.calendar_today_outlined,
                size: 17,
                color: AppColors.textTertiary,
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _FieldBox(
          child: TextField(
            controller: _memoController,
            decoration: const InputDecoration(
              hintText: '메모 (선택)',
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            style: AppTextStyles.body,
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {
            // 저장 로직은 담당자가 연결한다. (지출 저장 → 현재 지출액/남은 금액 갱신)
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('저장되었습니다. (목업)')),
            );
          },
          child: const Text('저장하기'),
        ),
      ],
    );
  }
}

class _FieldBox extends StatelessWidget {
  const _FieldBox({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: child,
      ),
    );
  }
}
