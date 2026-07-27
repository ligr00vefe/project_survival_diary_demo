import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../data/mock/mock_community.dart';
import '../../data/models.dart';
import '../../shared/widgets/empty_state_view.dart';
import '../root/root_shell.dart';
import 'widgets/post_card.dart';

/// 6번 화면 — 커뮤니티 (하단 네비 "커뮤니티" 탭).
/// 흐름도 [5. 커뮤니티 조회 흐름] + [6. 커뮤니티 작성 흐름] 진입점.
class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: MockCommunity.communityTabs.length,
    vsync: this,
  );

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => RootShell.goToTab(context, 0),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        ),
        title: const Text('커뮤니티'),
        actions: <Widget>[
          _WriteButton(
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.postWrite),
          ),
          const SizedBox(width: 12),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(46),
          child: Container(
            color: AppColors.surface,
            child: TabBar(
              controller: _tabController,
              indicatorColor: AppColors.primary,
              indicatorWeight: 2.5,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textTertiary,
              labelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              tabs: MockCommunity.communityTabs
                  .map((String label) => Tab(text: label))
                  .toList(),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: <Widget>[
          const _PostList(posts: MockCommunity.posts),
          _PostList(posts: MockCommunity.posts.reversed.toList()),
          // 팔로우는 제외 기능이므로 빈 상태 화면으로 처리한다.
          const _PostList(posts: <CommunityPost>[]),
        ],
      ),
    );
  }
}

class _PostList extends StatelessWidget {
  const _PostList({required this.posts});

  final List<CommunityPost> posts;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return const EmptyStateView(
        message: '표시할 게시글이 없어요',
        icon: Icons.forum_outlined,
        description: '다른 탭에서 인기 글을 확인해보세요.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 24),
      itemCount: posts.length,
      itemBuilder: (BuildContext context, int index) {
        final CommunityPost post = posts[index];
        return PostCard(
          post: post,
          onTap: () => Navigator.of(context).pushNamed(
            AppRoutes.postDetail,
            arguments: post,
          ),
        );
      },
    );
  }
}

class _WriteButton extends StatelessWidget {
  const _WriteButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(999),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            child: Text(
              '글쓰기',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
