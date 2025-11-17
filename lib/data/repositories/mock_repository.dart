import 'package:flutter/material.dart';
import '../../domain/models/card.dart';
import 'api_interface.dart';

class MockRepository extends ApiInterface {
  @override
  Future<List<CardData>?> loadData({String? q, OnErrorCallback? onError}) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final mockShows = [
      CardData(
        'Breaking Bad',
        descriptionText:
        'Жанры: Drama, Crime\nЯзык: English\n\nИстория школьного учителя химии, который становится наркобароном, чтобы обеспечить свою семью.',
        imageUrl:
        'https://static.tvmaze.com/uploads/images/original_untouched/0/2400.jpg',
        rating: 9.5,
      ),
      CardData(
        'Game of Thrones',
        descriptionText:
        'Жанры: Fantasy, Adventure\nЯзык: English\n\nЭпическая сага о борьбе за власть в мире Вестероса, где драконы и интриги переплетаются.',
        imageUrl:
        'https://static.tvmaze.com/uploads/images/original_untouched/190/476117.jpg',
        rating: 9.3,
      ),
      CardData(
        'Stranger Things',
        descriptionText:
        'Жанры: Sci-Fi, Horror\nЯзык: English\n\nГруппа детей сталкивается с сверхъестественными силами и секретами правительства в маленьком городке.',
        imageUrl:
        'https://static.tvmaze.com/uploads/images/original_untouched/200/501942.jpg',
        rating: 8.8,
      ),
      CardData(
        'The Witcher',
        descriptionText:
        'Жанры: Fantasy, Action\nЯзык: English\n\nИстория ведьмака Геральта из Ривии, охотника на монстров, ищущего своё место в мире людей.',
        imageUrl:
        'https://static.tvmaze.com/uploads/images/original_untouched/231/578761.jpg',
        rating: 8.2,
      ),
      CardData(
        'Sherlock',
        descriptionText:
        'Жанры: Crime, Mystery\nЯзык: English\n\nСовременная адаптация приключений Шерлока Холмса и доктора Ватсона в Лондоне XXI века.',
        imageUrl:
        'https://static.tvmaze.com/uploads/images/original_untouched/60/150357.jpg',
        rating: 9.1,
      ),
    ];

    // Поиск по названию
    if (q != null && q.isNotEmpty) {
      final searchTerm = q.toLowerCase();
      return mockShows
          .where((show) => show.text.toLowerCase().contains(searchTerm))
          .toList();
    }

    return mockShows;
  }
}
