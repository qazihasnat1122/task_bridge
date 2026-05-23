import 'package:freezed_annotation/freezed_annotation.dart';

part 'recurrence_rule.freezed.dart';
part 'recurrence_rule.g.dart';

enum RecurrenceFrequency { daily, weekly, monthly, custom }

@freezed
class RecurrenceRule with _$RecurrenceRule {
  const factory RecurrenceRule({
    required RecurrenceFrequency frequency,
    required int interval,
    @Default([]) List<int> daysOfWeek, // 0=Mon … 6=Sun
    int? dayOfMonth,
    DateTime? endDate,
    int? maxOccurrences,
  }) = _RecurrenceRule;

  factory RecurrenceRule.fromJson(Map<String, dynamic> json) =>
      _$RecurrenceRuleFromJson(json);
}
