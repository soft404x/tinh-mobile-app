class const HomeState({final bool isLoading = false, final String? error}) {
  HomeState copyWith({bool? isLoading, String? error}) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
