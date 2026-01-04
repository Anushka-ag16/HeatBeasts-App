import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heatbeasts/common/widgets/app_bottom_nav_bar.dart';
import 'package:heatbeasts/config/theme/theme.dart';
import 'package:heatbeasts/modules/home/controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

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
              _buildMatchCarousel(),
              AppSpacing.vGapSm,
              _buildCarouselIndicator(),
              AppSpacing.vGapXxl,
              _buildLiveStreamSection(),
              AppSpacing.vGapXxl,
              _buildProgressSection(),
              AppSpacing.vGapXxl,
              _buildTournamentsSection(),
              AppSpacing.vGapXxl,
              _buildBottomCardsRow(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
    );
  }

  Widget _buildHeader() {
    return Obx(() {
      return Row(
        children: [
          if (!controller.isSearching.value)
            const Text('HeatBeasts', style: AppTextStyles.pageTitle),
          if (!controller.isSearching.value) AppSpacing.hGapLg,
          Expanded(
            child: Container(
              height: AppSizes.searchBarHeight,
              decoration: AppDecorations.searchBar,
              child: Row(
                children: [
                  AppSpacing.hGapMd,
                  const Icon(
                    Icons.search,
                    color: AppColors.lightTextSecondary,
                    size: AppSizes.iconMd,
                  ),
                  AppSpacing.hGapSm,
                  Expanded(
                    child: TextField(
                      controller: controller.searchController,
                      onChanged: controller.onSearchChanged,
                      onSubmitted: controller.onSearchSubmitted,
                      onTap: () => controller.isSearching.value = true,
                      decoration: const InputDecoration(
                        hintText: 'Search',
                        hintStyle: AppTextStyles.inputHint,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        isDense: true,
                        filled: false,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                      style: AppTextStyles.inputText,
                    ),
                  ),
                  if (controller.searchQuery.value.isNotEmpty)
                    GestureDetector(
                      onTap: controller.clearSearch,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(
                          Icons.close,
                          color: AppColors.lightTextSecondary,
                          size: AppSizes.iconSm,
                        ),
                      ),
                    ),
                  AppSpacing.hGapXs,
                ],
              ),
            ),
          ),
          AppSpacing.hGapMd,
          _buildNotificationButton(),
        ],
      );
    });
  }

  Widget _buildNotificationButton() {
    return GestureDetector(
      onTap: controller.openNotifications,
      child: Stack(
        children: [
          Container(
            width: AppSizes.searchBarHeight,
            height: AppSizes.searchBarHeight,
            decoration: AppDecorations.notificationButton,
            child: const Icon(
              Icons.notifications_outlined,
              color: AppColors.lightTextPrimary,
              size: AppSizes.iconLg,
            ),
          ),
          if (controller.notificationCount.value > 0)
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                width: AppSizes.badgeLg,
                height: AppSizes.badgeLg,
                decoration: BoxDecoration(
                  color: AppColors.danger,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: Center(
                  child: Text(
                    '${controller.notificationCount.value}',
                    style: AppTextStyles.notificationCount,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMatchCarousel() {
    return SizedBox(
      height: AppSizes.liveMatchCardHeight,
      child: PageView(
        controller: controller.carouselController,
        onPageChanged: controller.onCarouselPageChanged,
        children: [
          _buildLiveMatchCard(),
          _buildUpcomingMatchesCard(),
          _buildPastHighlightsCard(),
        ],
      ),
    );
  }

  Widget _buildCarouselIndicator() {
    return Obx(() => Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(3, (index) {
              return GestureDetector(
                onTap: () => controller.goToCarouselPage(index),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: controller.currentCarouselIndex.value == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: controller.currentCarouselIndex.value == index
                        ? AppColors.primary
                        : AppColors.lightBorder,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
        ));
  }

  Widget _buildLiveMatchCard() {
    return Obx(() {
      final match = controller.liveMatch;
      return Container(
        height: AppSizes.liveMatchCardHeight,
        decoration: AppDecorations.liveMatchCard,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.large),
                child: CustomPaint(painter: _GridPatternPainter()),
              ),
            ),
            Padding(
              padding: AppSpacing.cardPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMatchBadges(),
                  const Spacer(),
                  _buildTeamsAndScore(match),
                  const Spacer(),
                  _buildMatchFooter(match),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildMatchBadges() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: AppSpacing.chipPadding,
          decoration: AppDecorations.primaryBadge,
          child: const Text('LIVE MATCH', style: AppTextStyles.badgePrimary),
        ),
        Container(
          padding: AppSpacing.chipPadding,
          decoration: AppDecorations.liveBadge,
          child: Row(
            children: [
              Container(
                width: AppSizes.badgeSm,
                height: AppSizes.badgeSm,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              AppSpacing.hGapXs,
              const Text('LIVE', style: AppTextStyles.badgeLive),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTeamsAndScore(RxMap<String, dynamic> match) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildTeamColumn(match['team1'] ?? 'Team 1', const Color(0xFF2B3A5F)),
        AppSpacing.hGapXxl,
        Column(
          children: [
            const Text('VS', style: AppTextStyles.vsText),
            AppSpacing.vGapXs,
            Text('${match['score1']} - ${match['score2']}',
                style: AppTextStyles.scoreDisplay),
          ],
        ),
        AppSpacing.hGapXxl,
        _buildTeamColumn(match['team2'] ?? 'Team 2', const Color(0xFF5F4B2B)),
      ],
    );
  }

  Widget _buildTeamColumn(String teamName, Color bgColor) {
    return Column(
      children: [
        Container(
          width: AppSizes.teamLogoMd,
          height: AppSizes.teamLogoMd,
          decoration: AppDecorations.teamLogo(backgroundColor: bgColor),
          child: Center(
            child: Text(
              teamName.substring(0, 1),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        AppSpacing.vGapXs,
        Text(teamName, style: AppTextStyles.teamName),
      ],
    );
  }

  Widget _buildMatchFooter(RxMap<String, dynamic> match) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'NOW STREAMING',
              style: AppTextStyles.caption.copyWith(
                color: const Color.fromRGBO(255, 255, 255, 0.5),
              ),
            ),
            Text(match['tournament'] ?? 'Tournament',
                style: AppTextStyles.cardTitleWhite),
          ],
        ),
        GestureDetector(
          onTap: controller.watchLiveMatch,
          child: Container(
            padding: AppSpacing.buttonPadding,
            decoration: AppDecorations.primaryButton,
            child: Row(
              children: [
                const Icon(Icons.play_arrow, color: Colors.black,
                    size: AppSizes.iconSm),
                AppSpacing.hGapXs,
                const Text('WATCH', style: AppTextStyles.buttonSmall),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingMatchesCard() {
    return Container(
      height: AppSizes.liveMatchCardHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.large),
        gradient: const LinearGradient(
          colors: [Color(0xFF1E3A5F), Color(0xFF0D1B2A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.large),
              child: CustomPaint(painter: _GridPatternPainter()),
            ),
          ),
          Padding(
            padding: AppSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: AppSpacing.chipPadding,
                  decoration: BoxDecoration(
                    color: AppColors.info,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'UPCOMING',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                AppSpacing.vGapMd,
                Expanded(
                  child: Obx(() => ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.upcomingMatches.length.clamp(0, 2),
                    separatorBuilder: (_, __) => AppSpacing.vGapSm,
                    itemBuilder: (context, index) {
                      final match = controller.upcomingMatches[index];
                      return Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${match['team1']} vs ${match['team2']}',
                              style: AppTextStyles.cardTitleWhite,
                            ),
                          ),
                          Text(
                            '${match['date']} • ${match['time']}',
                            style: AppTextStyles.captionWhite,
                          ),
                        ],
                      );
                    },
                  )),
                ),
                AppSpacing.vGapSm,
                Text(
                  'Swipe for more →',
                  style: AppTextStyles.captionWhite,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPastHighlightsCard() {
    return Container(
      height: AppSizes.liveMatchCardHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.large),
        gradient: const LinearGradient(
          colors: [Color(0xFF3D2B1F), Color(0xFF1A0E0A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.large),
              child: CustomPaint(painter: _GridPatternPainter()),
            ),
          ),
          Padding(
            padding: AppSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: AppSpacing.chipPadding,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B35),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'HIGHLIGHTS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                AppSpacing.vGapMd,
                Expanded(
                  child: Obx(() => ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.pastHighlights.length.clamp(0, 2),
                    separatorBuilder: (_, __) => AppSpacing.vGapSm,
                    itemBuilder: (context, index) {
                      final match = controller.pastHighlights[index];
                      return Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${match['team1']} ${match['score1']} - ${match['score2']} ${match['team2']}',
                                  style: AppTextStyles.cardTitleWhite,
                                ),
                                Text(
                                  match['highlight'] ?? '',
                                  style: AppTextStyles.captionWhite,
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.play_circle_outline,
                              color: Colors.white54, size: 24),
                        ],
                      );
                    },
                  )),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveStreamSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          emoji: '🎮',
          title: 'Live Stream',
          onViewAll: controller.viewAllStreams,
        ),
        AppSpacing.vGapLg,
        SizedBox(
          height: AppSizes.streamerCardHeight,
          child: Obx(() {
            return ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.liveStreamers.length,
              separatorBuilder: (_, __) => AppSpacing.hGapMd,
              itemBuilder: (context, index) {
                final streamer = controller.liveStreamers[index];
                return GestureDetector(
                  onTap: () => controller.openStream(streamer),
                  child: _buildStreamerCard(streamer),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _buildSectionHeader({
    required String emoji,
    required String title,
    VoidCallback? onViewAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            AppSpacing.hGapSm,
            Text(title, style: AppTextStyles.sectionTitle),
          ],
        ),
        if (onViewAll != null)
          GestureDetector(
            onTap: onViewAll,
            child: const Text('View All', style: AppTextStyles.linkText),
          ),
      ],
    );
  }

  Widget _buildStreamerCard(Map<String, dynamic> streamer) {
    return Container(
      width: AppSizes.streamerCardWidth,
      padding: AppSpacing.cardPaddingSmall,
      decoration: AppDecorations.lightCard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Color(streamer['avatarColor'] as int),
                child: Text(
                  streamer['username'].toString().substring(0, 1),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              AppSpacing.hGapSm,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      streamer['username'] ?? '',
                      style: AppTextStyles.streamerUsername,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      streamer['followers'] ?? '',
                      style: AppTextStyles.followerCount,
                    ),
                  ],
                ),
              ),
              if (streamer['isLive'] == true)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: AppDecorations.liveBadge,
                  child: const Text('LIVE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                      )),
                ),
            ],
          ),
          AppSpacing.vGapMd,
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: AppDecorations.lightSurface,
            child: Text(
              streamer['game'] ?? '',
              style: AppTextStyles.gameName,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Spacer(),
          Text('Popularity', style: AppTextStyles.caption),
        ],
      ),
    );
  }

  Widget _buildProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('👑', style: TextStyle(fontSize: 18)),
            AppSpacing.hGapSm,
            const Text('My Progress', style: AppTextStyles.sectionTitle),
          ],
        ),
        AppSpacing.vGapLg,
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: controller.viewSeasonRank,
                child: Obx(() => _buildProgressCard(
                      title: 'Season Rank',
                      subtitle: controller.seasonRank['rank'] ?? '',
                      progress: controller.seasonRank['progress'] ?? 0.0,
                      progressLabel: controller.seasonRank['label'] ?? '',
                      icon: Icons.diamond_outlined,
                    )),
              ),
            ),
            AppSpacing.hGapMd,
            Expanded(
              child: GestureDetector(
                onTap: controller.viewDailyQuests,
                child: Obx(() => _buildProgressCard(
                      title: 'Daily Quests',
                      subtitle:
                          '${controller.dailyQuests['completed']}/${controller.dailyQuests['total']} completed',
                      progress: (controller.dailyQuests['completed'] ?? 0) /
                          (controller.dailyQuests['total'] ?? 1),
                      progressLabel:
                          controller.dailyQuests['currentQuest'] ?? '',
                      icon: Icons.flag_outlined,
                    )),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressCard({
    required String title,
    required String subtitle,
    required double progress,
    required String progressLabel,
    required IconData icon,
  }) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: AppDecorations.lightCard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: AppSizes.iconSm, color: AppColors.primary),
              AppSpacing.hGapSm,
              Text(title, style: AppTextStyles.cardTitle),
            ],
          ),
          AppSpacing.vGapXs,
          Text(subtitle, style: AppTextStyles.bodySmall),
          AppSpacing.vGapMd,
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.lightSurface,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 6,
            ),
          ),
          AppSpacing.vGapSm,
          Text(progressLabel, style: AppTextStyles.caption),
        ],
      ),
    );
  }

  Widget _buildTournamentsSection() {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: AppDecorations.lightCardLarge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('TOURNAMENTS', style: AppTextStyles.label),
              Container(
                padding: AppSpacing.chipPadding,
                decoration: AppDecorations.successBadge,
                child: const Text('EXPERIENCE', style: AppTextStyles.badgeSuccess),
              ),
            ],
          ),
          AppSpacing.vGapLg,
          Obx(() {
            return Column(
              children: controller.tournaments
                  .map((t) => GestureDetector(
                        onTap: () => controller.openTournament(t),
                        child: _buildTournamentItem(t),
                      ))
                  .toList(),
            );
          }),
          AppSpacing.vGapLg,
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: controller.viewAllTournaments,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('VIEW ALL TOURNAMENTS',
                  style: AppTextStyles.buttonSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTournamentItem(Map<String, dynamic> tournament) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: AppSizes.teamLogoSm,
            height: AppSizes.teamLogoSm,
            decoration: AppDecorations.iconContainer(),
            child: const Icon(
              Icons.emoji_events_outlined,
              color: AppColors.primary,
              size: AppSizes.iconMd,
            ),
          ),
          AppSpacing.hGapMd,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tournament['name'] ?? '',
                    style: AppTextStyles.tournamentName),
                if (tournament['date']?.isNotEmpty == true ||
                    tournament['prize']?.isNotEmpty == true)
                  Text(
                    '${tournament['date']}${tournament['date']?.isNotEmpty == true && tournament['prize']?.isNotEmpty == true ? ' • ' : ''}${tournament['prize']}',
                    style: AppTextStyles.tournamentDetails,
                  ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: AppColors.lightTextSecondary),
        ],
      ),
    );
  }

  Widget _buildBottomCardsRow() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: controller.openProGearSetup,
            child: _buildProGearCard(),
          ),
        ),
        AppSpacing.hGapMd,
        Expanded(
          child: GestureDetector(
            onTap: controller.openNewsArticle,
            child: _buildNewsFeedCard(),
          ),
        ),
      ],
    );
  }

  Widget _buildProGearCard() {
    return Obx(() {
      final gear = controller.proGearSetup;
      return Container(
        height: AppSizes.bottomCardHeight,
        padding: AppSpacing.cardPaddingSmall,
        decoration: AppDecorations.proGearCard,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: AppDecorations.iconContainerTransparent,
              child: const Icon(Icons.headset, color: Colors.white,
                  size: AppSizes.iconMd),
            ),
            const Spacer(),
            Text(gear['title'] ?? 'Pro Gear Setup',
                style: AppTextStyles.cardTitleWhite),
            AppSpacing.vGapXs,
            Row(
              children: [
                Text(
                  'View Details',
                  style: AppTextStyles.captionWhite,
                ),
                AppSpacing.hGapXs,
                Text('${gear['views']}',
                    style: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.primary)),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildNewsFeedCard() {
    return Obx(() {
      final news = controller.newsFeed;
      return Container(
        height: AppSizes.bottomCardHeight,
        padding: AppSpacing.cardPaddingSmall,
        decoration: AppDecorations.newsCard,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: AppDecorations.iconContainer(),
              child: const Icon(Icons.article_outlined,
                  color: AppColors.primary, size: AppSizes.iconMd),
            ),
            const Spacer(),
            Text(
              news['title'] ?? 'News Feed',
              style: AppTextStyles.cardTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            AppSpacing.vGapXs,
            Text(
              'by ${news['author']}',
              style: AppTextStyles.caption,
            ),
          ],
        ),
      );
    });
  }
}

class _GridPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color.fromRGBO(255, 255, 255, 0.03)
      ..strokeWidth = 1;

    const spacing = 20.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
