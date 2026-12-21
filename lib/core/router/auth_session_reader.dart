import '../utils/result.dart';

/// Reads whether a persisted authentication session is present.
///
/// The router depends on this contract so core stays independent of the
/// auth feature implementation.
abstract interface class AuthSessionReader {
  Future<Result<bool>> readAuthenticated();
}
