import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/app/app.dart';
import 'package:venuza/core/di/injection.dart';
import 'package:venuza/i18n/strings.g.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    await configureDependencies();
    LocaleSettings.setLocale(AppLocale.en);
  });

  testWidgets('Home page shows Venuza welcome content', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text(t.app.name), findsWidgets);
    expect(find.text(t.app.tagline), findsOneWidget);
    expect(find.text(t.home.welcome(name: t.app.name)), findsOneWidget);
    expect(find.text(t.home.foundationReady), findsOneWidget);
  });
}
