sealed class NoticeFailure implements Exception {
  const NoticeFailure(this.code);

  final String code;
}

final class NoticeNetworkFailure extends NoticeFailure {
  const NoticeNetworkFailure() : super('network_error');
}

final class NoticeSaveFailure extends NoticeFailure {
  const NoticeSaveFailure() : super('save_error');
}

final class NoticeUnknownFailure extends NoticeFailure {
  const NoticeUnknownFailure() : super('unknown_error');
}
