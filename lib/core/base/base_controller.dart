import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heatbeasts/core/helpers/snackbar_helper.dart';

/// Base controller that provides common functionality for all controllers.
/// Extends this class for shared loading/error state management.
abstract class BaseController extends GetxController {
  // Loading state
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;
  final RxBool isLoadingMore = false.obs;

  // Error state
  final RxString errorMessage = ''.obs;
  final RxBool hasError = false.obs;

  // Pagination
  final RxInt currentPage = 1.obs;
  final RxBool hasMoreData = true.obs;

  /// Set loading state
  void setLoading(bool loading) {
    isLoading.value = loading;
    if (loading) {
      clearError();
    }
  }

  /// Set refreshing state (for pull-to-refresh)
  void setRefreshing(bool refreshing) {
    isRefreshing.value = refreshing;
  }

  /// Set loading more state (for pagination)
  void setLoadingMore(bool loadingMore) {
    isLoadingMore.value = loadingMore;
  }

  /// Set error state
  void setError(String message) {
    errorMessage.value = message;
    hasError.value = true;
    isLoading.value = false;
  }

  /// Clear error state
  void clearError() {
    errorMessage.value = '';
    hasError.value = false;
  }

  /// Show success message
  void showSuccess(String message) {
    SnackbarHelper.showSuccess(message);
  }

  /// Show error message
  void showError(String message) {
    SnackbarHelper.showError(message);
  }

  /// Show info message
  void showInfo(String message) {
    SnackbarHelper.showInfo(message);
  }

  /// Reset pagination
  void resetPagination() {
    currentPage.value = 1;
    hasMoreData.value = true;
  }

  /// Increment page for pagination
  void incrementPage() {
    currentPage.value++;
  }

  /// Generic async operation wrapper with loading state
  Future<T?> performAsyncOperation<T>({
    required Future<T> Function() operation,
    bool showLoading = true,
    bool showErrorSnackbar = true,
    VoidCallback? onSuccess,
    Function(String)? onError,
  }) async {
    try {
      if (showLoading) setLoading(true);

      final result = await operation();

      if (showLoading) setLoading(false);
      onSuccess?.call();

      return result;
    } catch (e) {
      if (showLoading) setLoading(false);
      final errorMsg = e.toString();
      setError(errorMsg);

      if (showErrorSnackbar) {
        showError(errorMsg);
      }

      onError?.call(errorMsg);
      return null;
    }
  }
}
