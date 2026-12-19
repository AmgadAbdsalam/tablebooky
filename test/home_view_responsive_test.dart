import 'package:booktable/data/data_source/local_data_source.dart';
import 'package:booktable/data/network/failure.dart';
import 'package:booktable/domain/models.dart';
import 'package:booktable/domain/repository/repository.dart';
import 'package:booktable/domain/usecases/home_use_case.dart';
import 'package:booktable/presentation/home/home_view.dart';
import 'package:booktable/presentation/home/home_view_model.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRepository implements Repository {
  @override
  Future<Either<Failure, HomeData>> getHomeData() async {
    return Right(
      HomeData([
        RestaurantData(
          'Very Long Restaurant Name That Could Overflow',
          '123 Downtown Avenue, Building 5, Floor 2, City Center',
          'Available Today',
          ['12:00', '1:30', '3:00', '5:00'],
        ),
        RestaurantData(
          'Pasta House',
          '45 Nile Street, Zamalek',
          'Available Tomorrow',
          ['2:00', '4:00', '6:30'],
        ),
      ]),
    );
  }
}

class _FakeLocalDataSource implements LocalDataSource {
  @override
  HomeData getData() => throw Exception('empty cache');

  @override
  saveDataToCash(HomeData homeData) {}
}

void main() {
  Future<void> pumpHomeAtSize(
    WidgetTester tester,
    Size size, {
    bool verticalMode = false,
  }) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final fakeUseCase = HomeUseCase(_FakeRepository());
    final fakeLocal = _FakeLocalDataSource();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeProvider.overrideWith(
            (ref) => HomeViewModel(fakeUseCase, fakeLocal, ref),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: HomeView(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    if (verticalMode) {
      await tester.tap(find.byIcon(Icons.arrow_forward_outlined).last);
      await tester.pumpAndSettle();
    }
  }

  testWidgets('HomeView has no overflow on very short narrow screen (320x480)',
      (tester) async {
    await pumpHomeAtSize(tester, const Size(320, 480));
    expect(tester.takeException(), isNull);
    expect(find.text('Very Long Restaurant Name That Could Overflow'), findsOneWidget);
  });

  testWidgets('HomeView has no overflow on landscape short screen (700x360)',
      (tester) async {
    await pumpHomeAtSize(tester, const Size(700, 360));
    expect(tester.takeException(), isNull);
  });

  testWidgets('HomeView vertical mode works without overflow on short screen',
      (tester) async {
    await pumpHomeAtSize(tester, const Size(360, 520), verticalMode: true);
    expect(tester.takeException(), isNull);
    expect(find.text('Pasta House'), findsOneWidget);
  });

  testWidgets('HomeView displays properly on tall screen (412x915)',
      (tester) async {
    await pumpHomeAtSize(tester, const Size(412, 915));
    expect(tester.takeException(), isNull);
  });
}
