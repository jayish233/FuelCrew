import 'package:fuelcrew/features/crew/domain/crew_snapshot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'crew_repository.g.dart';

abstract class CrewRepository {
  CrewSnapshot load();
}

final class FixtureCrewRepository implements CrewRepository {
  const FixtureCrewRepository();

  @override
  CrewSnapshot load() {
    return const CrewSnapshot(
      name: 'Gym Bros',
      inviteCode: 'K7Q2XP',
      members: [
        CrewMember(
          id: 'riya',
          name: 'Riya',
          initials: 'RI',
          rank: 1,
          score: 96,
          detail: '7/7 days · protein hit 6×',
          needsNudge: false,
          isYou: false,
        ),
        CrewMember(
          id: 'you',
          name: 'You',
          initials: 'JS',
          rank: 2,
          score: 88,
          detail: '6/7 days · protein hit 5×',
          needsNudge: false,
          isYou: true,
        ),
        CrewMember(
          id: 'arjun',
          name: 'Arjun',
          initials: 'AR',
          rank: 3,
          score: 74,
          detail: '5/7 days · protein hit 4×',
          needsNudge: false,
          isYou: false,
        ),
        CrewMember(
          id: 'karan',
          name: 'Karan',
          initials: 'KA',
          rank: 4,
          score: 41,
          detail: "2/7 days · hasn't logged today",
          needsNudge: true,
          isYou: false,
        ),
      ],
      activity: [
        CrewActivity(
          id: 'act-1',
          text: 'Arjun hit his protein goal',
          timeLabel: '2 h ago',
          tone: 'protein',
        ),
        CrewActivity(
          id: 'act-2',
          text: 'Riya is on a 21-day streak',
          timeLabel: 'This morning',
          tone: 'accent',
        ),
        CrewActivity(
          id: 'act-3',
          text: 'You nudged Karan to log lunch',
          timeLabel: 'Yesterday',
          tone: 'muted',
        ),
      ],
    );
  }
}

/// Fixture seam. Claude Code replaces this body with crew queries and nudges.
@Riverpod(keepAlive: true)
CrewRepository crewRepository(Ref ref) => const FixtureCrewRepository();
