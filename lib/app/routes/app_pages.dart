import 'package:get/get.dart';
import 'package:heatbeasts/app/routes/app_routes.dart';
import 'package:heatbeasts/modules/home/bindings/home_binding.dart';
import 'package:heatbeasts/modules/home/views/home.dart';
import 'package:heatbeasts/modules/profile/bindings/profile_binding.dart';
import 'package:heatbeasts/modules/profile/views/profile_view.dart';

class AppPages {
  static const initial = AppRoutes.home;

  static final routes = <GetPage>[
    // Home
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),

    // Profile
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),

    // TODO: Add Splash page
    // GetPage(
    //   name: AppRoutes.splash,
    //   page: () => const SplashView(),
    //   binding: SplashBinding(),
    // ),

    // TODO: Add Onboarding page
    // GetPage(
    //   name: AppRoutes.onboarding,
    //   page: () => const OnboardingView(),
    //   binding: OnboardingBinding(),
    // ),

    // TODO: Add Auth pages
    // GetPage(
    //   name: AppRoutes.login,
    //   page: () => const LoginView(),
    //   binding: AuthBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.register,
    //   page: () => const RegisterView(),
    //   binding: AuthBinding(),
    // ),

    // TODO: Add Analytics page
    // GetPage(
    //   name: AppRoutes.analytics,
    //   page: () => const AnalyticsView(),
    //   binding: AnalyticsBinding(),
    // ),

    // TODO: Add Arenas page
    // GetPage(
    //   name: AppRoutes.arenas,
    //   page: () => const ArenasView(),
    //   binding: ArenasBinding(),
    // ),

    // TODO: Add Blogs page
    // GetPage(
    //   name: AppRoutes.blogs,
    //   page: () => const BlogsView(),
    //   binding: BlogsBinding(),
    // ),

    // TODO: Add Community page
    // GetPage(
    //   name: AppRoutes.community,
    //   page: () => const CommunityView(),
    //   binding: CommunityBinding(),
    // ),

    // TODO: Add Learning page
    // GetPage(
    //   name: AppRoutes.learning,
    //   page: () => const LearningView(),
    //   binding: LearningBinding(),
    // ),

    // TODO: Add Mini Games page
    // GetPage(
    //   name: AppRoutes.miniGames,
    //   page: () => const MiniGamesView(),
    //   binding: MiniGamesBinding(),
    // ),

    // TODO: Add Recommendations page
    // GetPage(
    //   name: AppRoutes.recommendations,
    //   page: () => const RecommendationsView(),
    //   binding: RecommendationsBinding(),
    // ),

    // TODO: Add Rentals page
    // GetPage(
    //   name: AppRoutes.rentals,
    //   page: () => const RentalsView(),
    //   binding: RentalsBinding(),
    // ),

    // TODO: Add Tournaments page
    // GetPage(
    //   name: AppRoutes.tournaments,
    //   page: () => const TournamentsView(),
    //   binding: TournamentsBinding(),
    // ),
  ];
}
