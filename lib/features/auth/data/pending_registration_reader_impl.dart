import 'package:injectable/injectable.dart';

import '../../../core/router/pending_registration_reader.dart';
import '../../../core/utils/result.dart';
import '../domain/use_cases/get_pending_registration_use_case.dart';

@LazySingleton(as: PendingRegistrationReader)
class PendingRegistrationReaderImpl implements PendingRegistrationReader {
  PendingRegistrationReaderImpl(this._getPendingRegistration);

  final GetPendingRegistrationUseCase _getPendingRegistration;

  @override
  Future<Result<bool>> hasPending() async {
    final result = await _getPendingRegistration();
    return result.fold(
      onFailure: ResultFailure.new,
      onSuccess: (pending) => Success(pending != null),
    );
  }
}
