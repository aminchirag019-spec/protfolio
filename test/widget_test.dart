import 'package:flutter_test/flutter_test.dart';
import 'package:chirag_protfolio/app/portfolio_app.dart';

void main() {
  testWidgets('Portfolio app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const PortfolioApp());
    expect(find.text('CA'), findsOneWidget);
  });
}
