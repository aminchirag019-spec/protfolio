import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'portfolio_event.dart';
part 'portfolio_state.dart';

class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  PortfolioBloc() : super(const PortfolioState()) {
    on<LoadPortfolio>(_onLoadPortfolio);
    on<ScrollChanged>(_onScrollChanged);
  }

  void _onLoadPortfolio(LoadPortfolio event, Emitter<PortfolioState> emit) async {
    emit(state.copyWith(status: PortfolioStatus.loading));
    // Simulate loading delay
    await Future.delayed(const Duration(milliseconds: 1500));
    emit(state.copyWith(status: PortfolioStatus.success));
  }

  void _onScrollChanged(ScrollChanged event, Emitter<PortfolioState> emit) {
    final showBackToTop = event.offset > 300;
    if (showBackToTop != state.showBackToTop) {
      emit(state.copyWith(
        showBackToTop: showBackToTop,
        scrollOffset: event.offset,
      ));
    } else {
      emit(state.copyWith(scrollOffset: event.offset));
    }
  }
}
