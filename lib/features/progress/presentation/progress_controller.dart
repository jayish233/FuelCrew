import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'progress_controller.g.dart';

@Riverpod(keepAlive: true)
class ProgressController extends _$ProgressController {
  @override
  ProgressRange build() => ProgressRange.week;

  void select(ProgressRange range) => state = range;
}
