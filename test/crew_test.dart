import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/app/theme/app_theme.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/crew/data/crew_repository.dart';
import 'package:fuelcrew/features/crew/domain/consistency.dart';
import 'package:fuelcrew/features/crew/domain/crew_snapshot.dart';
import 'package:fuelcrew/features/crew/presentation/crew_controller.dart';
import 'package:fuelcrew/features/crew/presentation/crew_screen.dart';

const _crew = CrewSnapshot(
  name: 'Lift Club',
  inviteCode: 'ABC234',
  members: [
    CrewMember(
      id: 'u2',
      name: 'Karan',
      initials: 'KA',
      rank: 2,
      score: 0,
      detail: '0/7 days · protein hit 0×',
      needsNudge: true,
      isYou: false,
    ),
    CrewMember(
      id: 'u1',
      name: 'You',
      initials: 'AS',
      rank: 1,
      score: 0,
      detail: '0/7 days · protein hit 0×',
      needsNudge: false,
      isYou: true,
    ),
  ],
  activity: [],
);

/// Starts with no crew; create/join succeed unless [failWith] is set.
final class _FakeCrews implements CrewRepository {
  CrewSnapshot? crew;
  String? failWith;
  String? created;
  String? joined;

  @override
  Future<Result<CrewSnapshot?>> load() async => Success(crew);

  @override
  Future<Result<Unit>> createCrew(String name) async {
    if (failWith case final message?) {
      return Failure(message);
    }
    created = name;
    crew = _crew;
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> joinCrew(String code) async {
    if (failWith case final message?) {
      return Failure(message);
    }
    joined = code;
    crew = _crew;
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> leaveCrew() async {
    crew = null;
    return const Success(unit);
  }

  /// Mirrors the server: the second nudge to the same person is refused.
  final nudged = <String>{};

  @override
  Future<Result<Unit>> nudge(String memberId) async {
    if (!nudged.add(memberId)) {
      return const Failure(
        'You already nudged them today. Try again tomorrow.',
      );
    }
    return const Success(unit);
  }
}

void main() {
  test('relativeTime', () {
    final now = DateTime(2026, 12, 4, 15);
    expect(
      relativeTime(now.subtract(const Duration(seconds: 20)), now),
      'Just now',
    );
    expect(relativeTime(DateTime(2026, 12, 4, 14, 55), now), '5 min ago');
    expect(relativeTime(DateTime(2026, 12, 4, 9), now), '6 h ago');
    expect(relativeTime(DateTime(2026, 12, 3, 23, 30), now), 'Yesterday');
    expect(relativeTime(DateTime(2026, 11, 30, 12), now), '4 days ago');
  });

  test('initialsOf', () {
    expect(initialsOf('Jayish Satheesh'), 'JS');
    expect(initialsOf('Riya'), 'RI');
    expect(initialsOf('  arjun  k  mehta '), 'AM');
    expect(initialsOf('A'), 'A');
    expect(initialsOf('   '), '?');
  });

  group('CrewController', () {
    late _FakeCrews repo;
    late ProviderContainer container;

    setUp(() async {
      repo = _FakeCrews();
      container =
          ProviderContainer(
              overrides: [crewRepositoryProvider.overrideWithValue(repo)],
            )
            // The first build waits for the session.
            ..listen(crewControllerProvider, (_, _) {});
      await pumpEventQueue();
    });

    tearDown(() => container.dispose());

    CrewController notifier() =>
        container.read(crewControllerProvider.notifier);

    test('no crew loads as null data', () {
      final state = container.read(crewControllerProvider);
      expect(state.hasValue, isTrue);
      expect(state.value, isNull);
    });

    test('create trims the name and reloads the crew', () async {
      expect(await notifier().create('  Lift Club '), isNull);
      expect(repo.created, 'Lift Club');
      expect(container.read(crewControllerProvider).value, _crew);
    });

    test('nudge confirms once, then explains the daily limit', () async {
      await notifier().create('Lift Club');
      final karan = _crew.members.first;
      expect(await notifier().nudge(karan), 'Nudged Karan');
      expect(
        await notifier().nudge(karan),
        'You already nudged them today. Try again tomorrow.',
      );
    });

    test('a failed join returns the message and keeps no crew', () async {
      repo.failWith = 'No crew with that code';
      expect(await notifier().join('ZZZZZZ'), 'No crew with that code');
      expect(container.read(crewControllerProvider).value, isNull);
    });
  });

  group('CrewScreen', () {
    late _FakeCrews repo;

    Future<void> pump(WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [crewRepositoryProvider.overrideWithValue(repo)],
          child: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: MaterialApp(
              theme: AppTheme.dark(useNetworkFonts: false),
              home: const Scaffold(body: CrewScreen()),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    setUp(() => repo = _FakeCrews());

    testWidgets('no crew: create one and land on the crew', (tester) async {
      await pump(tester);
      expect(find.text('No crew yet'), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'Lift Club');
      await tester.pump();
      await tester.tap(find.text('Create crew'));
      await tester.pumpAndSettle();

      expect(find.text('Lift Club'), findsOneWidget);
      expect(find.text('ABC234'), findsOneWidget);
    });

    testWidgets('a second nudge on the same day toasts the limit', (
      tester,
    ) async {
      repo.crew = _crew;
      await pump(tester);

      await tester.tap(find.text('Nudge'));
      await tester.pumpAndSettle();
      expect(find.text('Nudged Karan'), findsOneWidget);

      await tester.tap(find.text('Nudge'));
      // The new toast waits for the previous one to animate out.
      await tester.pumpAndSettle();
      expect(
        find.text('You already nudged them today. Try again tomorrow.'),
        findsOneWidget,
      );
    });

    testWidgets('a failed join shows the message as a toast', (tester) async {
      repo.failWith = 'No crew with that code';
      await pump(tester);

      await tester.enterText(find.byType(TextField).last, 'zzzzzz');
      await tester.pump();
      await tester.tap(find.text('Join with code'));
      await tester.pump();

      expect(find.text('No crew with that code'), findsOneWidget);
      expect(find.text('No crew yet'), findsOneWidget);
    });
    testWidgets('Leave crew asks first, then shows Create / Join', (
      tester,
    ) async {
      repo.crew = _crew;
      await pump(tester);
      await tester.tap(find.text('Leave crew'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.crew, isNotNull);

      await tester.tap(find.text('Leave crew'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Leave'));
      await tester.pumpAndSettle();
      expect(repo.crew, isNull);
      expect(find.text('No crew yet'), findsOneWidget);
    });
  });

  group('Consistency', () {
    LoggedDay day(
      String id, {
      bool kcal = false,
      bool protein = false,
      DateTime? on,
    }) => (
      userId: id,
      day: on ?? DateTime(2026, 12, 4),
      hitKcal: kcal,
      hitProtein: protein,
    );

    test("counts only the member's own days", () {
      final week = Consistency.of('a', [
        day('a', kcal: true, protein: true),
        day('a', protein: true),
        day('b', kcal: true, protein: true),
      ]);
      expect(week.daysLogged, 2);
      expect(week.kcalHits, 1);
      expect(week.proteinHits, 2);
      expect(week.detail, '2/7 days · protein hit 2×');
    });

    test('score runs 0 to 100', () {
      expect(Consistency.of('a', []).score, 0);
      final perfect = [
        for (var i = 0; i < 7; i++) day('a', kcal: true, protein: true),
      ];
      expect(Consistency.of('a', perfect).score, 100);
      // Logging every day with no goals hit is a third of the score.
      expect(
        Consistency.of('a', [for (var i = 0; i < 7; i++) day('a')]).score,
        33,
      );
    });

    test('ranks by score, then days logged, then join order', () {
      final days = [
        // b: 2 days, both hits each -> 6/21; c: 3 days, no hits -> 3/21
        day('b', kcal: true, protein: true),
        day('b', kcal: true, protein: true),
        day('c'),
        day('c'),
        day('c'),
        // d: 1 day, both hits -> 3/21, fewer days than c
        day('d', kcal: true, protein: true),
      ];
      final ranked = rankByConsistency([
        'a',
        'd',
        'c',
        'e',
        'b',
      ], (id) => Consistency.of(id, days));
      expect(ranked, ['b', 'c', 'd', 'a', 'e']);
    });

    final now = DateTime(2026, 12, 4, 15);
    DateTime ago(int days) => DateTime(2026, 12, 4 - days);

    test('weekOf keeps today and the 6 days before it', () {
      final days = [for (var i = 0; i < 9; i++) day('a', on: ago(i))];
      expect(weekOf(days, now).map((d) => d.day), [
        for (var i = 0; i < 7; i++) ago(i),
      ]);
    });

    test('streakOf counts back past the 7-day window', () {
      final days = [
        for (var i = 1; i <= 10; i++) day('a', on: ago(i)),
        day('b', on: ago(0)),
      ];
      expect(streakOf('a', days, now), 10); // today not logged yet
      expect(streakOf('b', days, now), 1);
      expect(streakOf('c', days, now), 0);
    });

    test('crewFeed merges nudges and goal hits, newest first', () {
      final feed = crewFeed(
        nudges: [
          (id: 'n1', text: 'You nudged Karan', at: DateTime(2026, 12, 4, 9)),
          (id: 'n2', text: 'Riya nudged you', at: DateTime(2026, 12, 2, 8)),
        ],
        week: [
          day('r', protein: true, on: ago(0)),
          day('k', kcal: true, on: ago(1)),
          day('r', kcal: true, protein: true, on: ago(3)),
          day('k', on: ago(0)), // logged, no goal: not in the feed
        ],
        nameOf: (id) => id == 'r' ? 'Riya' : 'Karan',
        now: now,
      );
      expect(
        [for (final a in feed) a.text],
        [
          'Riya hit the protein goal',
          'You nudged Karan',
          'Karan hit the calorie goal',
          'Riya nudged you',
          'Riya hit both daily goals',
        ],
      );
      expect(
        [for (final a in feed) a.timeLabel],
        ['Today', '6 h ago', 'Yesterday', '2 days ago', '3 days ago'],
      );
      expect(
        crewFeed(
          nudges: const [],
          week: const [],
          nameOf: (id) => id,
          now: now,
        ),
        isEmpty,
      );
    });
  });
}
