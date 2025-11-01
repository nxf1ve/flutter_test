import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../domain/models/card.dart';
import '../details_page/details_page.dart';

part 'card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: const Body(),
      floatingActionButton: const Icon(Icons.add),
    );
  }
}

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      CardData(
        'Ноутбук игровой',
        descriptionText: 'Мощный игровой ноутбук',
        icon: Icons.computer,
        price: 89999,
        imageUrl:
        'https://avatars.mds.yandex.net/get-mpic/3927509/img_id8995514600342478476.jpeg/orig',
      ),
      CardData(
        'Смартфон',
        descriptionText: 'Крутой смартфон!',
        icon: Icons.phone_iphone,
        price: 54999,
        imageUrl:
        'https://cdn1.technopark.ru/technopark/photos_resized/product/1000_1000/667516/5_667516.jpg',
      ),
      CardData(
        'Наушники',
        descriptionText: 'Беспроводные наушники с шумоподавлением',
        icon: Icons.headphones,
        price: 12999,
        imageUrl:
        'https://avatars.mds.yandex.net/get-mpic/14688430/2a000001992e8eba15eb7f7f6a6e106d270f/orig',
      ),
      CardData(
        'Умные часы',
        descriptionText: 'Смарт-часы с функцией отслеживания здоровья',
        icon: Icons.watch,
        price: 15999,
        imageUrl:
        'https://almi.ru/storage/images/categories/0004/6377/00046377.jpg',
      ),
    ];

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: data.map((data) {
            return _Card.fromData(
              data,
              onLike: (String title, bool isLiked) =>
                  _showSnackBar(context, title, isLiked),
              onTap: () => _navToDetails(context, data),
            );
          }).toList(),
        ),
      ),
    );
  }

  void _navToDetails(BuildContext context, CardData data) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => DetailsPage(data)),
    );
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$title ${isLiked ? 'понравился' : 'больше не нравится'}',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}