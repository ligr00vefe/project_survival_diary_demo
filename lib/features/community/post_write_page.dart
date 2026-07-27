import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_community.dart';
import '../../shared/widgets/pill_chip.dart';

/// 커뮤니티 > 글쓰기.
/// 흐름도 [6. 커뮤니티 작성 흐름] — 카테고리 / 제목 / 내용 입력 후 등록.
class PostWritePage extends StatefulWidget {
  const PostWritePage({super.key});

  @override
  State<PostWritePage> createState() => _PostWritePageState();
}

class _PostWritePageState extends State<PostWritePage> {
  String? _category;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  /// 예외 상태: 필수 입력 누락
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(_clearError);
    _bodyController.addListener(_clearError);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _clearError() {
    if (_errorMessage != null) setState(() => _errorMessage = null);
  }

  void _submit() {
    final String? error = _validate();
    if (error != null) {
      setState(() => _errorMessage = error);
      return;
    }

    // pop 이후에는 이 위젯의 context를 쓸 수 없으므로 messenger를 먼저 확보한다.
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger.showSnackBar(
      const SnackBar(content: Text('게시글이 등록되었습니다. (목업)')),
    );
  }

  String? _validate() {
    if (_category == null) return '카테고리를 선택해주세요.';
    if (_titleController.text.trim().isEmpty) return '제목을 입력해주세요.';
    if (_bodyController.text.trim().isEmpty) return '내용을 입력해주세요.';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('글쓰기'),
        actions: <Widget>[
          TextButton(
            onPressed: _submit,
            child: Text(
              '등록',
              style: AppTextStyles.body.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('카테고리', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: MockCommunity.postCategories.map((String category) {
                return PillChip(
                  label: category,
                  selected: category == _category,
                  onTap: () => setState(() {
                    _category = category;
                    _errorMessage = null;
                  }),
                );
              }).toList(),
            ),
            const SizedBox(height: 22),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: '제목을 입력해주세요',
                border: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
              ),
              style: AppTextStyles.sectionTitle,
            ),
            const Divider(height: 24),
            TextField(
              controller: _bodyController,
              maxLines: 12,
              decoration: const InputDecoration(
                hintText: '어떤 절약 이야기를 나누고 싶으신가요?\n'
                    '(자유롭게 작성해주세요)',
                border: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
              ),
              style: AppTextStyles.body.copyWith(height: 1.7),
            ),
            if (_errorMessage != null) ...<Widget>[
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  const Icon(
                    Icons.error_outline,
                    size: 15,
                    color: AppColors.danger,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _errorMessage!,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.danger,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submit,
              child: const Text('등록하기'),
            ),
          ],
        ),
      ),
    );
  }
}
