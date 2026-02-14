import 'package:flutter_test/flutter_test.dart';
import 'package:user_profile_hackathon/main.dart';

void main() {
  testWidgets('App launches and shows Profile title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const UserProfileApp());

    // Verify that our app shows the profile title.
    // Note: This might fail if Riverpod providers aren't scoped correctly in the test, 
    // but UserProfileApp includes ProviderScope, so it should be fine.
    
    // However, since we are using Async/Future in the repository, the initial state is loading.
    // We expect to see a CircularProgressIndicator or just the title.
    
    // Allow time for any animations or scheduled tasks
    await tester.pump();
    
    // Check if the title exists in the AppBar
    expect(find.text('My Profile'), findsOneWidget);
  });
}
