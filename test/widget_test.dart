import 'package:flutter_test/flutter_test.dart';
import 'package:community_hub/main.dart';

void main() {
  testWidgets('Community Hub home screen displays correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CommunityHubApp());

    expect(find.text('Community Hub'), findsOneWidget);
    expect(find.text('Welcome to Community Hub!'), findsOneWidget);

    expect(find.text('Hassan Restaurant'), findsOneWidget);
    expect(find.text('Tarar Mini Market'), findsOneWidget);
    expect(find.text('Abdi Barber Shop'), findsOneWidget);

    expect(
      find.text('Discover local businesses and services in your community.'),
      findsOneWidget,
    );
  });
}
