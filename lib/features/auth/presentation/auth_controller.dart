import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/data/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  bool build() => false;

  Future<String?> signInWithGoogle() async {
    final result = await ref.read(authRepositoryProvider).signInWithGoogle();
    return _message(result);
  }

  Future<String?> sendMagicLink(String email) async {
    final result = await ref.read(authRepositoryProvider).sendMagicLink(email);
    return _message(result) ?? 'Check your email for the sign-in link';
  }

  String? _message(Result<Unit> result) {
    return switch (result) {
      Success() => null,
      Failure(:final message) => message,
    };
  }
}
