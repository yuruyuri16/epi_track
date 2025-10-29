/// Firebase Functions status codes
enum FirebaseFunctionsErrorCode {
  /// The operation completed successfully.
  ok('ok'),

  /// The operation was cancelled (typically by the caller).
  cancelled('cancelled'),

  /// Unknown error or an error from a different error domain.
  unknown('unknown'),

  /// Client specified an invalid argument. Note that this
  ///   differs from `failed-precondition`. `invalid-argument` indicates
  ///   arguments that are problematic regardless of the state of the system
  ///   (e.g. an invalid field name).
  invalidArgument('invalid-argument'),

  /// Deadline expired before operation could complete.
  ///   For operations that change the state of the system, this error may be
  ///   returned even if the operation has completed successfully. For
  ///   example, a successful response from a server could have been delayed
  ///   long enough for the deadline to expire.
  deadlineExceeded('deadline-exceeded'),

  /// Some requested entity (e.g. a file or directory) was not found.
  notFound('not-found'),

  /// The entity being created already exists.
  alreadyExists('already-exists'),

  /// The caller does not have permission to execute the specified operation.
  ///   `permission-denied` must not be used for rejections caused by exhausting
  ///   some resource. Instead, use `resource-exhausted` for those errors.
  permissionDenied('permission-denied'),

  /// Some resource has been exhausted, perhaps a per-user quota, or perhaps the
  ///   entire file system is out of space.
  resourceExhausted('resource-exhausted'),

  /// The operation was rejected because the system is not in a state required for
  ///   the operation's execution. For example, the directory to be deleted is
  ///   non-empty, an rmdir operation is applied to a non-directory, etc.
  ///   A litmus test that may help a service implementors in deciding
  ///   between failed-precondition and aborted is to ask whether a user could
  ///   reasonably be expected to continue with those parameters.
  failedPrecondition('failed-precondition'),

  /// The operation was aborted, typically due to a concurrency issue like
  ///   a transaction abort.
  aborted('aborted'),

  /// The operation was attempted past the valid range. E.g., seeking or
  ///   reading past end-of-file.
  ///   Unlike `invalid-argument`, this error indicates a problem that may
  ///   be fixed if the system state changes. For example, a 32-bit file system
  ///   will generate `out-of-range` if asked to read at an offset that is
  ///   not in the range [0,2^32-1], but it will generate `invalid-argument`
  ///   if asked to read from a negative offset.
  outOfRange('out-of-range'),

  /// Operation is not implemented or not supported/enabled in this service.
  unimplemented('unimplemented'),

  /// Internal errors. Means some invariants expected by underlying system has
  ///   been broken. If you see one of these errors, something is very broken.
  internal('internal'),

  /// The service is currently unavailable. This is most likely a transient
  /// condition and may be corrected by retrying with a backoff.
  unavailable('unavailable'),

  /// Unrecoverable data loss or corruption.
  dataLoss('data-loss'),

  /// The request does not have valid authentication credentials for the
  ///   operation.
  unauthenticated('unauthenticated');

  const FirebaseFunctionsErrorCode(this.code);

  /// The error code.
  final String code;
}

sealed class FirebaseFailure implements Exception {
  const FirebaseFailure(this.error);

  /// The error which was caught.
  final Object error;
}
