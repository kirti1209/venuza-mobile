import '../utils/result.dart';

/// Reads whether post-auth location setup has already been completed.
///
/// The router depends on this contract so core stays independent of the
/// location feature implementation.
abstract interface class LocationSetupReader {
  Future<Result<bool>> readCompleted();
}
