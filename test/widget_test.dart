import 'package:flutter_test/flutter_test.dart';
import 'package:mashrou3/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeViewerApp());
    expect(find.text('Recipe Viewer'), findsOneWidget);
  });
}