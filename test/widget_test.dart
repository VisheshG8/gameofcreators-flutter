// Game of Creators app widget tests

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:game_of_creator_mobile/constants/app_constants.dart';
import 'package:game_of_creator_mobile/widgets/brand_logo.dart';
import 'package:game_of_creator_mobile/widgets/error_widget.dart';
import 'package:game_of_creator_mobile/widgets/loading_widget.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('Brand logo shows the app name', (tester) async {
    await tester.pumpWidget(_wrap(const Center(child: BrandLogo())));
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('Offline screen shows message and retries', (tester) async {
    var retried = 0;
    await tester.pumpWidget(_wrap(NoInternetWidget(onRetry: () => retried++)));
    expect(find.text(AppConstants.noInternetTitle), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(retried, 1);
  });

  testWidgets('Page error screen shows a friendly message', (tester) async {
    await tester.pumpWidget(_wrap(PageLoadErrorWidget(onRetry: () {})));
    expect(find.text(AppConstants.loadErrorTitle), findsOneWidget);
  });

  testWidgets('Loading screen renders', (tester) async {
    await tester.pumpWidget(_wrap(const LoadingWidget(progress: 0.2)));
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
  });
}
