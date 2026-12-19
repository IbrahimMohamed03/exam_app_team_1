import 'package:json_annotation/json_annotation.dart';

part 'history_subject_model.g.dart';

@JsonSerializable(explicitToJson: true)
class HistorySubjectModel {
  @JsonKey(name: "_id")
  final String? id;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "icon")
  final String? icon;

  const HistorySubjectModel({
    this.id,
    this.name,
    this.icon,
  });

  factory HistorySubjectModel.fromJson(Map<String, dynamic> json) =>
      _$HistorySubjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$HistorySubjectModelToJson(this);
}
