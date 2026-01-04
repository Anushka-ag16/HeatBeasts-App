import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heatbeasts/common/widgets/app_bottom_nav_bar.dart';
import 'package:heatbeasts/config/theme/theme.dart';
import 'package:heatbeasts/modules/profile/controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.pagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSpacing.vGapLg,
              _buildHeader(),
              AppSpacing.vGapXl,
              _buildProfileCard(),
              AppSpacing.vGapXl,
              _buildTabBar(),
              AppSpacing.vGapXl,
              _buildSeasonStatsCard(),
              AppSpacing.vGapXxl,
              _buildLearningHubSection(),
              AppSpacing.vGapXxl,
              _buildFeaturedBlogsSection(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 3),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'PRO',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            AppSpacing.hGapMd,
            const Text('Player Hub', style: AppTextStyles.sectionTitle),
          ],
        ),
        GestureDetector(
          onTap: controller.shareProfile,
          child: Container(
            width: 40,
            height: 40,
            decoration: AppDecorations.notificationButton,
            child: const Icon(
              Icons.ios_share_outlined,
              color: AppColors.lightTextPrimary,
              size: AppSizes.iconMd,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE8EAF6), Color(0xFFF5F6FB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildAvatar(),
              AppSpacing.hGapLg,
              Expanded(child: _buildUserInfo()),
            ],
          ),
          AppSpacing.vGapXl,
          _buildStatsRow(),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xFF1A1F38),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Center(
            child: Icon(
              Icons.headphones,
              color: Colors.white,
              size: 36,
            ),
          ),
        ),
        Positioned(
          bottom: -4,
          left: 0,
          right: 0,
          child: Center(
            child: Obx(() => Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Lvl ${controller.level.value}',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )),
          ),
        ),
      ],
    );
  }

  Widget _buildUserInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() => Text(
              controller.username.value,
              style: AppTextStyles.sectionTitle,
            )),
        AppSpacing.vGapSm,
        _buildXPBar(),
        AppSpacing.vGapXs,
        Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'XP ${controller.currentXP.value}/${controller.maxXP.value}',
                  style: AppTextStyles.caption,
                ),
                const Text('Next Lvl', style: AppTextStyles.caption),
              ],
            )),
      ],
    );
  }

  Widget _buildXPBar() {
    return Obx(() {
      final progress = controller.xpProgress;
      return Container(
        height: 8,
        decoration: BoxDecoration(
          color: AppColors.lightSurface,
          borderRadius: BorderRadius.circular(4),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Container(
                  width: constraints.maxWidth * progress,
                  decoration: BoxDecoration(
                    gradient: AppColors.lightCtaGradient,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            );
          },
        ),
      );
    });
  }

  Widget _buildStatsRow() {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Win Rate', '${controller.winRate.value.toInt()}%'),
            Container(
              width: 1,
              height: 40,
              color: AppColors.lightBorder,
            ),
            _buildStatItem('K/D Ratio', controller.kdRatio.value.toString()),
            Container(
              width: 1,
              height: 40,
              color: AppColors.lightBorder,
            ),
            _buildStatItem('Matches', controller.totalMatches.value.toString()),
          ],
        ));
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.caption),
        AppSpacing.vGapXs,
        Text(
          value,
          style: AppTextStyles.sectionTitle.copyWith(fontSize: 20),
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    return Obx(() => Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.lightSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Row(
            children: List.generate(
              controller.tabs.length,
              (index) => Expanded(
                child: GestureDetector(
                  onTap: () => controller.changeTab(index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: controller.currentTabIndex.value == index
                          ? AppColors.lightCard
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      boxShadow: controller.currentTabIndex.value == index
                          ? AppShadows.cardShadow
                          : null,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _getTabIcon(index),
                          size: 16,
                          color: controller.currentTabIndex.value == index
                              ? AppColors.lightTextPrimary
                              : AppColors.lightTextSecondary,
                        ),
                        AppSpacing.hGapXs,
                        Text(
                          controller.tabs[index],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: controller.currentTabIndex.value == index
                                ? AppColors.lightTextPrimary
                                : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ));
  }

  IconData _getTabIcon(int index) {
    switch (index) {
      case 0:
        return Icons.emoji_events_outlined;
      case 1:
        return Icons.sports_esports_outlined;
      case 2:
        return Icons.school_outlined;
      default:
        return Icons.emoji_events_outlined;
    }
  }

  Widget _buildSeasonStatsCard() {
    return Obx(() {
      final stats = controller.seasonStats;
      return Container(
        padding: AppSpacing.cardPadding,
        decoration: AppDecorations.lightCard,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text('⭐', style: TextStyle(fontSize: 16)),
                    AppSpacing.hGapSm,
                    const Text('Season Stats', style: AppTextStyles.cardTitle),
                  ],
                ),
                Container(
                  padding: AppSpacing.chipPadding,
                  decoration: AppDecorations.successBadge,
                  child: Text(
                    stats['trend'] ?? '',
                    style: AppTextStyles.badgeSuccess,
                  ),
                ),
              ],
            ),
            AppSpacing.vGapXl,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSeasonStatItem('${stats['total']}', 'TOTAL'),
                Container(
                  width: 1,
                  height: 50,
                  color: AppColors.lightBorder,
                ),
                _buildSeasonStatItem('${stats['wins']}', 'WINS'),
                Container(
                  width: 1,
                  height: 50,
                  color: AppColors.lightBorder,
                ),
                _buildSeasonStatItem('${stats['top3']}', 'TOP 3'),
              ],
            ),
            AppSpacing.vGapXl,
            _buildProgressRow(
              'Season Points',
              stats['seasonPoints'] ?? 0.8,
              '${((stats['seasonPoints'] ?? 0.8) * 100).toInt()}%',
            ),
            AppSpacing.vGapMd,
            _buildProgressRow(
              'Win Streak',
              (stats['winStreak'] ?? 5) / 10,
              '${stats['winStreak']} Games',
              isYellow: true,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSeasonStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.sectionTitle.copyWith(fontSize: 24),
        ),
        AppSpacing.vGapXs,
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }

  Widget _buildProgressRow(String label, double progress, String value,
      {bool isYellow = false}) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: AppTextStyles.bodySmall),
        ),
        Expanded(
          flex: 4,
          child: Container(
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              borderRadius: BorderRadius.circular(4),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: constraints.maxWidth * progress,
                    decoration: BoxDecoration(
                      gradient: isYellow
                          ? AppColors.lightCtaGradient
                          : const LinearGradient(
                              colors: [Color(0xFF00E4FF), Color(0xFF3B82F6)],
                            ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        AppSpacing.hGapMd,
        SizedBox(
          width: 60,
          child: Text(
            value,
            style: AppTextStyles.cardTitle,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildLearningHubSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Learning Hub', style: AppTextStyles.sectionTitle),
            Row(
              children: [
                _buildNavArrow(Icons.chevron_left),
                AppSpacing.hGapXs,
                _buildNavArrow(Icons.chevron_right),
              ],
            ),
          ],
        ),
        AppSpacing.vGapLg,
        SizedBox(
          height: 180,
          child: Obx(() => ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.learningCourses.length,
                separatorBuilder: (_, __) => AppSpacing.hGapMd,
                itemBuilder: (context, index) {
                  final course = controller.learningCourses[index];
                  return GestureDetector(
                    onTap: () => controller.openLearningCourse(course),
                    child: _buildLearningCard(course),
                  );
                },
              )),
        ),
      ],
    );
  }

  Widget _buildNavArrow(IconData icon) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 18, color: AppColors.lightTextSecondary),
    );
  }

  Widget _buildLearningCard(Map<String, dynamic> course) {
    return Container(
      width: 160,
      padding: AppSpacing.cardPaddingSmall,
      decoration: BoxDecoration(
        color: Color(course['color'] as int),
        borderRadius: BorderRadius.circular(AppRadius.medium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Color(course['iconColor'] as int),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              course['type'] ?? '',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Spacer(),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Icon(
                Icons.play_circle_outline,
                size: 30,
                color: Color(course['iconColor'] as int),
              ),
            ),
          ),
          AppSpacing.vGapSm,
          Text(
            course['title'] ?? '',
            style: AppTextStyles.cardTitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          AppSpacing.vGapXs,
          Row(
            children: [
              Text(
                '${((course['progress'] ?? 0.0) * 100).toInt()}% Complete',
                style: AppTextStyles.caption,
              ),
              const Spacer(),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: Color(course['iconColor'] as int),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  size: 14,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedBlogsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Featured Blogs', style: AppTextStyles.sectionTitle),
        AppSpacing.vGapLg,
        Obx(() => Row(
              children: controller.featuredBlogs.take(2).map((blog) {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: blog == controller.featuredBlogs.first ? 6 : 0,
                      left: blog == controller.featuredBlogs.first ? 0 : 6,
                    ),
                    child: GestureDetector(
                      onTap: () => controller.openBlog(blog),
                      child: _buildBlogCard(blog),
                    ),
                  ),
                );
              }).toList(),
            )),
      ],
    );
  }

  Widget _buildBlogCard(Map<String, dynamic> blog) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Color(blog['color'] as int),
        borderRadius: BorderRadius.circular(AppRadius.medium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                blog['icon'] ?? '📄',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
          AppSpacing.vGapMd,
          Text(
            blog['title'] ?? '',
            style: AppTextStyles.cardTitle,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
