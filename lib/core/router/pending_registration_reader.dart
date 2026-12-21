import '../utils/result.dart';

/// Reads whether a pending registration exists for route gating.
abstract interface class PendingRegistrationReader {
  Future<Result<bool>> hasPending();
}
