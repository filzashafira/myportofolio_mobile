import 'package:json_annotation/json_annotation.dart';

part 'award.g.dart';

/// Award yang disinkronkan dengan AwardSerializer di Django.
@JsonSerializable(fieldRename: FieldRename.snake)
class Award {
  const Award({
    this.id,
    required this.title,
    required this.description,
    required this.techStack,
    this.awardUrl = '',
    this.awardImageUrl = '',
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Award.fromJson(Map<String, dynamic> json) => _$AwardFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String description;
  final String techStack;
  @JsonKey(defaultValue: '')
  final String awardUrl;
  @JsonKey(defaultValue: '')
  final String awardImageUrl;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  Map<String, dynamic> toJson() => _$AwardToJson(this);
}
