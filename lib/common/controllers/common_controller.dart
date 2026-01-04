import 'package:get/get.dart';
import 'package:heatbeasts/core/services/storage_service.dart';

/// Common controller for app-wide state management.
/// Holds user info, auth status, and other shared state.
class CommonController extends GetxController {
  // Auth state
  final RxBool isLoggedIn = false.obs;
  final RxBool isLoading = true.obs;

  // User info
  final RxString userId = ''.obs;
  final RxString userName = ''.obs;
  final RxString userEmail = ''.obs;
  final RxString userAvatar = ''.obs;

  // App state
  final RxBool isOnboardingComplete = false.obs;

  StorageService get _storage => Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    _initializeAuth();
  }

  /// Initialize auth state from storage
  Future<void> _initializeAuth() async {
    isLoading.value = true;

    try {
      final token = _storage.getAccessToken();
      isLoggedIn.value = token != null && token.isNotEmpty;

      if (isLoggedIn.value) {
        userId.value = _storage.getUserId() ?? '';
        // Load other user info from storage if available
      }

      isOnboardingComplete.value = _storage.getOnboardingDone();
    } catch (e) {
      isLoggedIn.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Update user info after login
  void setUser({
    required String id,
    required String name,
    required String email,
    String? avatar,
  }) {
    userId.value = id;
    userName.value = name;
    userEmail.value = email;
    userAvatar.value = avatar ?? '';
    isLoggedIn.value = true;

    // Persist to storage
    _storage.saveUserId(id);
  }

  /// Clear user info on logout
  Future<void> logout() async {
    await _storage.clearTokens();

    userId.value = '';
    userName.value = '';
    userEmail.value = '';
    userAvatar.value = '';
    isLoggedIn.value = false;
  }

  /// Mark onboarding as complete
  Future<void> completeOnboarding() async {
    await _storage.setOnboardingDone(true);
    isOnboardingComplete.value = true;
  }

  /// Check if user needs to see onboarding
  bool get needsOnboarding => !isOnboardingComplete.value;

  /// Check if user has valid session
  bool get hasValidSession => isLoggedIn.value && userId.value.isNotEmpty;
}
