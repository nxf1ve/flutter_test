import 'package:json_annotation/json_annotation.dart';

part 'shows_dto.g.dart';

@JsonSerializable(createToJson: false)
class ShowDto {
  final ShowDataDto? show;

  const ShowDto({this.show});

  factory ShowDto.fromJson(Map<String, dynamic> json) =>
      _$ShowSearchDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class ShowDataDto {
  final int? id;
  final String? name;
  final String? summary;
  final String? language;
  final List<String>? genres;
  final Map<String, dynamic>? image;
  final Map<String, dynamic>? rating;

  const ShowDataDto({
    this.id,
    this.name,
    this.summary,
    this.language,
    this.genres,
    this.image,
    this.rating,
  });

  factory ShowDataDto.fromJson(Map<String, dynamic> json) =>
      _$ShowDtoFromJson(json);

  String? get imageMedium => image?['medium'] as String?;
  String? get imageOriginal => image?['original'] as String?;
  double? get ratingAverage => rating?['average'] != null
      ? (rating!['average'] as num).toDouble()
      : null;
}
