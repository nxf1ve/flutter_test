import 'package:testproject/data/dtos/shows_dto.dart';
import 'package:testproject/domain/models/card.dart';

const _imagePlaceholder =
    'https://static.tvmaze.com/images/no-img/no-img-portrait-text.png';

extension ShowDtoToModel on ShowDataDto {
  CardData toDomain() => CardData(
    name ?? 'UNKNOWN',
    imageUrl: imageMedium ?? imageOriginal ?? _imagePlaceholder,
    descriptionText: _makeDescriptionText(language, genres, summary),
    rating: rating != null && rating!['average'] != null
        ? (rating!['average'] as num).toDouble()
        : 0.0,
  );

  String _makeDescriptionText(
      String? language,
      List<String>? genres,
      String? summary,
      ) {
    final parts = <String>[];
    if (language != null) parts.add('Язык: $language');
    if (genres != null && genres.isNotEmpty) {
      parts.add('Жанры: ${genres.join(", ")}');
    }
    if (summary != null) {
      final cleanSummary = summary.replaceAll(RegExp(r'<[^>]*>'), '');
      parts.add('\n$cleanSummary');
    }
    return parts.join('\n');
  }
}
