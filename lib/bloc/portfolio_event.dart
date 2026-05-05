part of 'portfolio_bloc.dart';

abstract class PortfolioEvent extends Equatable {
  const PortfolioEvent();

  @override
  List<Object> get props => [];
}

class LoadPortfolio extends PortfolioEvent {}

class ScrollChanged extends PortfolioEvent {
  final double offset;
  const ScrollChanged(this.offset);

  @override
  List<Object> get props => [offset];
}
