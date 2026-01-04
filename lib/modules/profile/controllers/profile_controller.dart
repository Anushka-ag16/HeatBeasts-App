import 'package:get/get.dart';

class ProfileController extends GetxController {
  // User profile data
  final RxString username = 'ShadowStriker_X'.obs;
  final RxInt level = 65.obs;
  final RxInt currentXP = 4500.obs;
  final RxInt maxXP = 6000.obs;
  
  // Player stats
  final RxDouble winRate = 72.0.obs;
  final RxDouble kdRatio = 3.5.obs;
  final RxInt totalMatches = 1240.obs;

  // Current tab
  final RxInt currentTabIndex = 0.obs;
  final tabs = ['Tournaments', 'Game', 'Learning'];

  // Season stats
  final RxMap<String, dynamic> seasonStats = <String, dynamic>{
    'total': 45,
    'wins': 32,
    'top3': 10,
    'seasonPoints': 0.80,
    'winStreak': 5,
    'trend': '+12% vs last week',
  }.obs;

  // Learning hub courses
  final RxList<Map<String, dynamic>> learningCourses = <Map<String, dynamic>>[
    {
      'title': 'Master the New Meta',
      'type': 'Strategy',
      'progress': 0.80,
      'color': 0xFFFFF9C4, // Light yellow
      'iconColor': 0xFFFFB22C,
    },
    {
      'title': 'Advanced Aim Training',
      'type': 'Skill',
      'progress': 0.60,
      'color': 0xFFE8F5E9, // Light green
      'iconColor': 0xFF2ECC71,
    },
    {
      'title': 'Map Positioning Guide',
      'type': 'Tactical',
      'progress': 0.45,
      'color': 0xFFE3F2FD, // Light blue
      'iconColor': 0xFF3B82F6,
    },
  ].obs;

  // Featured blogs
  final RxList<Map<String, dynamic>> featuredBlogs = <Map<String, dynamic>>[
    {
      'title': 'Esports Arena Booking Guide',
      'icon': '🎯',
      'color': 0xFFE8F5E9,
    },
    {
      'title': 'Top Gaming Mice 2024',
      'icon': '🖱️',
      'color': 0xFFFFF9C4,
    },
    {
      'title': 'Pro Settings Revealed',
      'icon': '⚙️',
      'color': 0xFFE3F2FD,
    },
  ].obs;

  // Tournament history
  final RxList<Map<String, dynamic>> tournamentHistory = <Map<String, dynamic>>[
    {
      'name': 'ESL Pro League S18',
      'placement': '2nd',
      'prize': '\$5,000',
      'date': 'Dec 2024',
    },
    {
      'name': 'Winter Championship',
      'placement': '1st',
      'prize': '\$10,000',
      'date': 'Nov 2024',
    },
    {
      'name': 'Regional Qualifiers',
      'placement': '3rd',
      'prize': '\$2,500',
      'date': 'Oct 2024',
    },
  ].obs;

  // Methods
  void changeTab(int index) {
    currentTabIndex.value = index;
  }

  void shareProfile() {
    Get.snackbar('Share', 'Sharing profile...');
  }

  void openLearningCourse(Map<String, dynamic> course) {
    Get.snackbar('Learning', 'Opening ${course['title']}...');
  }

  void openBlog(Map<String, dynamic> blog) {
    Get.snackbar('Blog', 'Opening ${blog['title']}...');
  }

  void viewAllLearning() {
    Get.snackbar('Learning Hub', 'View all courses...');
  }

  void viewAllBlogs() {
    Get.snackbar('Blogs', 'View all blogs...');
  }

  double get xpProgress => currentXP.value / maxXP.value;
}
