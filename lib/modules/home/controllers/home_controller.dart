import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heatbeasts/app/routes/app_routes.dart';
import 'package:heatbeasts/core/helpers/snackbar_helper.dart';

class HomeController extends GetxController {
  // Bottom navigation index
  final RxInt currentNavIndex = 0.obs;

  // Search
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxBool isSearching = false.obs;

  // Live match data
  final RxMap<String, dynamic> liveMatch = <String, dynamic>{
    'team1': 'Liquid',
    'team2': 'Fnatic',
    'score1': 2,
    'score2': 1,
    'tournament': 'Grand Finals',
    'isLive': true,
  }.obs;

  // Upcoming matches
  final RxList<Map<String, dynamic>> upcomingMatches = <Map<String, dynamic>>[
    {
      'team1': 'NaVi',
      'team2': 'G2',
      'date': 'Jan 5',
      'time': '8:00 PM',
      'tournament': 'ESL Pro League',
    },
    {
      'team1': 'Cloud9',
      'team2': 'Vitality',
      'date': 'Jan 6',
      'time': '6:00 PM',
      'tournament': 'BLAST Premier',
    },
  ].obs;

  // Past match highlights
  final RxList<Map<String, dynamic>> pastHighlights = <Map<String, dynamic>>[
    {
      'team1': 'FaZe',
      'team2': 'MOUZ',
      'score1': 3,
      'score2': 2,
      'tournament': 'IEM Cologne',
      'highlight': 'Best of 5 Finals',
    },
    {
      'team1': 'Heroic',
      'team2': 'ENCE',
      'score1': 2,
      'score2': 0,
      'tournament': 'Major Qualifier',
      'highlight': 'Dominant Victory',
    },
  ].obs;

  // Carousel state
  final RxInt currentCarouselIndex = 0.obs;
  late PageController carouselController;

  @override
  void onInit() {
    super.onInit();
    carouselController = PageController();
  }

  // Live streamers
  final RxList<Map<String, dynamic>> liveStreamers = <Map<String, dynamic>>[
    {
      'username': 'GamerGal88',
      'followers': '162K followers',
      'game': 'Playing new RPG!',
      'isLive': true,
      'avatarColor': 0xFFFF7A4A,
    },
    {
      'username': 'Dan',
      'followers': '89K followers',
      'game': 'AnyR Speed...',
      'isLive': false,
      'avatarColor': 0xFF3B82F6,
    },
    {
      'username': 'ProPlayer99',
      'followers': '256K followers',
      'game': 'Ranked Matches',
      'isLive': true,
      'avatarColor': 0xFF10B981,
    },
  ].obs;

  // Progress data
  final RxMap<String, dynamic> seasonRank = <String, dynamic>{
    'rank': 'Diamond',
    'progress': 0.55,
    'label': '55% To Master',
  }.obs;

  final RxMap<String, dynamic> dailyQuests = <String, dynamic>{
    'completed': 3,
    'total': 5,
    'currentQuest': 'Get 50 Headshots',
  }.obs;

  // Tournaments
  final RxList<Map<String, dynamic>> tournaments = <Map<String, dynamic>>[
    {
      'name': 'ESL One New York',
      'date': 'Dec 25',
      'prize': '\$250k Prize',
      'status': 'Upcoming',
    },
    {
      'name': 'Major League 2023',
      'date': '',
      'prize': '',
      'status': 'Upcoming',
    },
    {
      'name': 'Global Showdown',
      'date': 'Day 10',
      'prize': '15M Prize',
      'status': 'Ongoing',
    },
  ].obs;

  // Pro gear setup
  final RxMap<String, dynamic> proGearSetup = <String, dynamic>{
    'title': 'Pro Gear Setup',
    'views': '15',
    'author': 'GamerPro',
  }.obs;

  // News feed
  final RxMap<String, dynamic> newsFeed = <String, dynamic>{
    'title': 'New patch notes 6.2: Huge meta changes arriving',
    'description':
        'See how recent character buffs and orb in affecting you...',
    'author': 'Mr Admin',
  }.obs;

  // Notifications count
  final RxInt notificationCount = 3.obs;

  @override
  void onClose() {
    searchController.dispose();
    carouselController.dispose();
    super.onClose();
  }

  // ============ Carousel ============

  void onCarouselPageChanged(int index) {
    currentCarouselIndex.value = index;
  }

  void goToCarouselPage(int index) {
    carouselController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // ============ Navigation ============

  void onNavTap(int index) {
    currentNavIndex.value = index;
    
    switch (index) {
      case 0:
        // Already on home
        break;
      case 1:
        SnackbarHelper.showInfo('Explore feature coming soon!');
        break;
      case 2:
        SnackbarHelper.showInfo('Arena feature coming soon!');
        break;
      case 3:
        Get.toNamed(AppRoutes.profile);
        break;
    }
  }

  // ============ Search ============

  void onSearchChanged(String value) {
    searchQuery.value = value;
    // Implement search logic here
    if (value.isNotEmpty) {
      debugPrint('Searching for: $value');
    }
  }

  void onSearchSubmitted(String value) {
    if (value.trim().isEmpty) return;
    
    SnackbarHelper.showInfo('Searching for "$value"...');
    // Navigate to search results or filter content
  }

  void toggleSearch() {
    isSearching.value = !isSearching.value;
    if (!isSearching.value) {
      searchController.clear();
      searchQuery.value = '';
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  // ============ Notifications ============

  void openNotifications() {
    SnackbarHelper.showInfo('You have ${notificationCount.value} new notifications');
    // Navigate to notifications screen
    // Get.toNamed(AppRoutes.notifications);
  }

  // ============ Live Match ============

  void watchLiveMatch() {
    SnackbarHelper.showSuccess(
      'Opening live match: ${liveMatch['team1']} vs ${liveMatch['team2']}',
      title: 'Live Match',
    );
    // Navigate to live match stream
    // Get.toNamed(AppRoutes.liveMatch, arguments: liveMatch);
  }

  // ============ Live Streams ============

  void viewAllStreams() {
    SnackbarHelper.showInfo('Viewing all live streams...');
    // Navigate to streams list
    // Get.toNamed(AppRoutes.streams);
  }

  void openStream(Map<String, dynamic> streamer) {
    SnackbarHelper.showSuccess(
      'Opening ${streamer['username']}\'s stream',
      title: 'Live Stream',
    );
    // Navigate to stream
    // Get.toNamed(AppRoutes.stream, arguments: streamer);
  }

  // ============ Progress ============

  void viewSeasonRank() {
    SnackbarHelper.showInfo('Current rank: ${seasonRank['rank']}');
    // Navigate to rank details
    // Get.toNamed(AppRoutes.ranking);
  }

  void viewDailyQuests() {
    SnackbarHelper.showInfo('Daily Quests: ${dailyQuests['completed']}/${dailyQuests['total']} completed');
    // Navigate to quests
    // Get.toNamed(AppRoutes.quests);
  }

  // ============ Tournaments ============

  void viewAllTournaments() {
    SnackbarHelper.showInfo('Viewing all tournaments...');
    // Navigate to tournaments list
    // Get.toNamed(AppRoutes.tournaments);
  }

  void openTournament(Map<String, dynamic> tournament) {
    SnackbarHelper.showSuccess(
      'Opening ${tournament['name']}',
      title: 'Tournament',
    );
    // Navigate to tournament details
    // Get.toNamed(AppRoutes.tournamentDetail, arguments: tournament);
  }

  // ============ Pro Gear & News ============

  void openProGearSetup() {
    SnackbarHelper.showInfo('Opening Pro Gear Setup...');
    // Navigate to gear setup
    // Get.toNamed(AppRoutes.gearSetup);
  }

  void openNewsFeed() {
    SnackbarHelper.showInfo('Opening News Feed...');
    // Navigate to news
    // Get.toNamed(AppRoutes.news);
  }

  void openNewsArticle() {
    SnackbarHelper.showInfo('Opening: ${newsFeed['title']}');
    // Navigate to article
    // Get.toNamed(AppRoutes.newsArticle, arguments: newsFeed);
  }
}
