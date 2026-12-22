import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:nabd/core/styles/constant_styles.dart';
import 'package:nabd/core/styles/constant_theme.dart';
import 'package:nabd/core/utls/format_time.dart';
import 'package:nabd/core/widgets/app_button.dart';
import 'package:nabd/core/widgets/app_dialog.dart';
import 'package:nabd/core/widgets/default_home_appbar.dart';
import 'package:nabd/core/widgets/rating_badge.dart';
import 'package:nabd/core/widgets/settings_row.dart';
import 'package:nabd/features/authorization/data/models/user_model.dart';
import 'package:nabd/features/chats/presentation/views/widgets/build_message_card.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_ad_card.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_doc_card.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_doc_details_card.dart';
import 'package:nabd/features/layout/presentation/views/widgets/build_bottom_nav.dart';
import 'package:nabd/features/search/presentation/views/widgets/build_doc_tile.dart';

final UserModel longNamed = UserModel.fromJson({
  'name': 'عبد الرحمن محمد عبد العزيز المنشاوي الأنصاري',
  'specialty': 'النساء والتوليد وجراحات المناظير الدقيقة',
  'image': 1,
  'rating': '4.666666666666667',
});

/// Pumps [child] the way the app shows it: Arabic, themed, on a 360 px phone
/// with text enlarged to 1.3.
Future<void> pumpApp(
  WidgetTester tester,
  Widget child, {
  double textScale = 1.3,
}) async {
  tester.view.physicalSize = const Size(360, 740);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      builder:
          (_, _) => MaterialApp(
            theme: ConstantTheme.light,
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            builder:
                (context, page) => MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.linear(textScale)),
                  child: page!,
                ),
            home: Scaffold(body: child),
          ),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(() async {
    ConstantStyles.font = (style) => style;
    await initializeDateFormatting('ar', null);
  });

  testWidgets('doctor cards fit a long name at 360 px and large text', (
    tester,
  ) async {
    await pumpApp(
      tester,
      ListView(
        children: [
          SizedBox(
            height: 260,
            child: Row(children: [BuildDocCard(doctorModel: longNamed)]),
          ),
          BuildDocTile(doctorModel: longNamed),
          BuildDocDetailsCard(doctorModel: longNamed),
        ],
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('د. ${longNamed.name}'), findsAtLeastNWidgets(2));
  });

  testWidgets('home card fits large text and keeps its dots in step', (
    tester,
  ) async {
    await pumpApp(tester, const Column(children: [BuildAdCard()]));
    expect(tester.takeException(), isNull);
    expect(find.textContaining('استشر الأطباء'), findsOneWidget);

    // Right-to-left, so the next slide comes in from the left.
    await tester.fling(find.byType(PageView), const Offset(300, 0), 1000);
    await tester.pumpAndSettle();
    final slide = find.textContaining('لا تحتار');
    expect(slide, findsOneWidget);
    // The longest message is shown whole, not cut by the card.
    final text = tester.renderObject<RenderBox>(
      find.descendant(of: slide, matching: find.byType(RichText)),
    );
    expect(
      text.getMinIntrinsicHeight(text.size.width),
      lessThanOrEqualTo(text.size.height),
    );
    final widths =
        tester
            .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
            .map((dot) => dot.constraints!.maxWidth)
            .toList();
    expect(widths, [6, 20, 6]);
  });

  testWidgets('bubbles sit on opposite sides, mine at the end side', (
    tester,
  ) async {
    final time = Timestamp.fromDate(DateTime(2026, 1, 5, 18, 20));
    await pumpApp(
      tester,
      ListView(
        children: [
          BuildMessageCard(message: 'تمام، شكراً!', time: time, isMine: true),
          BuildMessageCard(message: 'Hello, ok?', time: time, isMine: false),
          BuildMessageCard(
            message: 'رسالة طويلة جدًا ' * 12,
            time: time,
            isMine: false,
            endsGroup: false,
          ),
        ],
      ),
    );

    expect(tester.takeException(), isNull);
    final mine = find.text('تمام، شكراً!');
    final other = find.text('Hello, ok?');
    expect(tester.getCenter(mine).dx, lessThan(180));
    expect(tester.getCenter(other).dx, greaterThan(180));
    // Each message is laid out in its own direction, so punctuation stays put.
    expect(tester.widget<Text>(mine).textDirection, TextDirection.rtl);
    expect(tester.widget<Text>(other).textDirection, TextDirection.ltr);
    // Only bubbles that end a group carry the time.
    expect(find.text(FormatTime.formatClock(time)), findsNWidgets(2));
  });

  testWidgets('bottom bar runs right to left and reports taps', (tester) async {
    int? tapped;
    const labels = ['الرئيسية', 'البحث', 'الرسائل', 'الإعدادات'];
    await pumpApp(
      tester,
      Align(
        alignment: Alignment.bottomCenter,
        child: BuildBottomNav(
          labels: labels,
          icons: const [
            Icon(Icons.home_outlined),
            Icon(Icons.search_rounded),
            Icon(Icons.forum_outlined),
            Icon(Icons.settings_outlined),
          ],
          currentIndex: 0,
          onTap: (index) => tapped = index,
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    final first = tester.getCenter(find.text(labels.first)).dx;
    expect(first, greaterThan(tester.getCenter(find.text(labels.last)).dx));
    await tester.tap(find.text(labels[2]));
    expect(tapped, 2);
    for (final item in find.byType(InkWell).evaluate()) {
      expect(item.size!.height, greaterThanOrEqualTo(48));
    }
  });

  testWidgets('back button sits at the right and works', (tester) async {
    var backs = 0;
    await pumpApp(
      tester,
      DefaultAppbar(
        title: 'تعديل معلومات الملف الشخصي',
        canBack: true,
        backFunction: () => backs++,
      ),
    );

    expect(tester.takeException(), isNull);
    final arrow = find.byIcon(Icons.arrow_back_rounded);
    expect(tester.getCenter(arrow).dx, greaterThan(300));
    expect(Icons.arrow_back_rounded.matchTextDirection, isTrue);
    await tester.tap(arrow);
    expect(backs, 1);
  });

  testWidgets('dialog buttons fire, and a loading one does not', (
    tester,
  ) async {
    final pressed = <String>[];
    Widget dialog({required bool isLoading}) => AppDialog(
      title: 'هل ترغب في تقييم هذا الطبيب؟',
      actions: [
        AppButton(
          label: 'تأكيد',
          isLoading: isLoading,
          onPressed: () => pressed.add('confirm'),
        ),
        AppButton(
          label: 'إلغاء',
          isPrimary: false,
          onPressed: () => pressed.add('cancel'),
        ),
      ],
    );

    await pumpApp(tester, dialog(isLoading: false));
    await tester.tap(find.text('تأكيد'));
    await tester.tap(find.text('إلغاء'));
    expect(pressed, ['confirm', 'cancel']);

    await pumpApp(tester, dialog(isLoading: true));
    await tester.tap(find.byType(AppButton).first, warnIfMissed: false);
    expect(pressed, ['confirm', 'cancel']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('settings row taps and rating is rounded', (tester) async {
    var taps = 0;
    await pumpApp(
      tester,
      Column(
        children: [
          SettingsRow(
            icon: Icons.person_outline_rounded,
            title: 'معلومات الملف الشخصي',
            description: 'تعديل الملف الشخصي',
            onTap: () => taps++,
          ),
          RatingBadge(rating: longNamed.rating),
        ],
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('4.7'), findsOneWidget);
    await tester.tap(find.byType(SettingsRow));
    expect(taps, 1);
  });

  test('day headings compare calendar days, not hours', () {
    final now = DateTime(2026, 1, 8, 8);
    String day(DateTime date) =>
        FormatTime.formatDay(Timestamp.fromDate(date), now: now);

    expect(day(DateTime(2026, 1, 8, 1)), 'اليوم');
    expect(day(DateTime(2026, 1, 7, 23)), 'أمس');
    expect(day(DateTime(2026, 1, 5, 12)), 'الاثنين');
    expect(day(DateTime(2025, 12, 1)), '1/12/2025');
  });
}
