part of 'portfolio_bloc.dart';

enum PortfolioStatus { initial, loading, success, failure }

class PortfolioState extends Equatable {
  final PortfolioStatus status;
  final bool showBackToTop;
  final double scrollOffset;

  const PortfolioState({
    this.status = PortfolioStatus.initial,
    this.showBackToTop = false,
    this.scrollOffset = 0,
  });

  PortfolioState copyWith({
    PortfolioStatus? status,
    bool? showBackToTop,
    double? scrollOffset,
  }) {
    return PortfolioState(
      status: status ?? this.status,
      showBackToTop: showBackToTop ?? this.showBackToTop,
      scrollOffset: scrollOffset ?? this.scrollOffset,
    );
  }

  @override
  List<Object> get props => [status, showBackToTop, scrollOffset];
}
