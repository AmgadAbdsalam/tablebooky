import 'package:booktable/presentation/main/main_view_model.dart';
import 'package:booktable/presentation/profile/profile_view.dart';
import 'package:booktable/presentation/profile/profile_view_model.dart';
import 'package:booktable/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProfileViewModel', () {
    test('initializes with default profile values and updates fields', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final initialState = container.read(profileViewProvider);
      expect(initialState.name, AppStrings.defaultUserName);
      expect(initialState.phone, AppStrings.defaultUserPhone);
      expect(initialState.email, AppStrings.defaultUserEmail);
      expect(initialState.savingsAmount, 20);

      final viewModel = container.read(profileViewProvider.notifier);
      viewModel.updatePhone('+20 100 123 4567');
      viewModel.updateEmail('bob.updated@email.com');

      final updatedState = container.read(profileViewProvider);
      expect(updatedState.phone, '+20 100 123 4567');
      expect(updatedState.email, 'bob.updated@email.com');
    });

    test('validates phone and email inputs properly', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final viewModel = container.read(profileViewProvider.notifier);

      expect(viewModel.validatePhone(''), AppStrings.emptyFieldError);
      expect(viewModel.validatePhone('123'), AppStrings.invalidPhoneError);
      expect(viewModel.validatePhone('+1 121 587 1321'), isNull);

      expect(viewModel.validateEmail(''), AppStrings.emptyFieldError);
      expect(viewModel.validateEmail('invalid-email'), AppStrings.invalidEmailError);
      expect(viewModel.validateEmail('bob.smith@email.com'), isNull);
    });

    test('logout resets main bottom navigation index to home (0)', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(mainProvider.notifier).selectBottomNavigationBarIcon(3);
      expect(container.read(mainProvider).currentIndex, 3);

      container.read(profileViewProvider.notifier).logout();
      expect(container.read(mainProvider).currentIndex, 0);
    });
  });

  testWidgets('ProfileView displays profile design and edits email via Riverpod',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: ProfileView(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text(AppStrings.yourProfile), findsOneWidget);
    expect(find.text(AppStrings.defaultUserName), findsOneWidget);
    expect(find.text(AppStrings.defaultUserPhone), findsOneWidget);
    expect(find.text(AppStrings.defaultUserEmail), findsOneWidget);
    expect(find.text(AppStrings.onYourRecentBookings), findsOneWidget);
    expect(find.text(AppStrings.logOut), findsOneWidget);

    await tester.tap(find.text(AppStrings.defaultUserEmail));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.editEmailTitle), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'new.bob@email.com');
    await tester.tap(find.text(AppStrings.save));
    await tester.pumpAndSettle();

    expect(find.text('new.bob@email.com'), findsOneWidget);
  });
}
