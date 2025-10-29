import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'report.freezed.dart';
part 'report.g.dart';

/// {@template report}
/// A report of a case.
/// {@endtemplate}
@Freezed(toJson: true)
abstract class Report with _$Report {
  /// {@macro report}
  factory Report({
    required String condition,
    required String regionCode,
    required double lat,
    required double lng,
  }) = _Report;

  Report._({String? eventId})
    : eventId = eventId ?? const Uuid().v4(),
      eventTimeUtc = DateTime.now().toIso8601String();

  @override
  final String eventId;

  @override
  final String eventTimeUtc;
}
