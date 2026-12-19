class const WelcomeState({final int pageIndex = 0}) {
  WelcomeState copyWith({int? pageIndex}) {
    return WelcomeState(pageIndex: pageIndex ?? this.pageIndex);
  }
}
