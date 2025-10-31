import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Pyzhov Egor Andreevich PIbd-32'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _CardData {
  final String text;
  final String descriptionText;
  final IconData icon;
  final String? imageUrl;
  final double price;

  _CardData(
      this.text, {
        required this.descriptionText,
        this.icon = Icons.ac_unit_outlined,
        this.imageUrl,
        required this.price,
      });
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: const MyWidget(),
      floatingActionButton: const Icon(Icons.add),
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      _CardData(
        'Ноутбук игровой',
        descriptionText: 'Мощный игровой ноутбук',
        icon: Icons.computer,
        price: 89999,
        imageUrl:
        'https://avatars.mds.yandex.net/get-mpic/3927509/img_id8995514600342478476.jpeg/orig',
      ),
      _CardData(
        'Смартфон',
        descriptionText: 'Крутой смартфон!',
        icon: Icons.phone_iphone,
        price: 54999,
        imageUrl:
        'https://cdn1.technopark.ru/technopark/photos_resized/product/1000_1000/667516/5_667516.jpg',
      ),
      _CardData(
        'Наушники',
        descriptionText: 'Беспроводные наушники с шумоподавлением',
        icon: Icons.headphones,
        price: 12999,
        imageUrl:
        'https://avatars.mds.yandex.net/get-mpic/14688430/2a000001992e8eba15eb7f7f6a6e106d270f/orig',
      ),
      _CardData(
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
          children: data.map((e) => _Card.fromData(e)).toList(),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String text;
  final IconData icon;
  final String descriptionText;
  final String? imageUrl;
  final double price;

  const _Card(
      this.text, {
        this.icon = Icons.savings_rounded,
        required this.descriptionText,
        this.imageUrl,
        required this.price,
      });

  factory _Card.fromData(_CardData data) => _Card(
    data.text,
    descriptionText: data.descriptionText,
    icon: data.icon,
    imageUrl: data.imageUrl,
    price: data.price,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.blue,
          width: 3,
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 140,
              width: 100,
              child: Image.network(
                imageUrl ?? '',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Placeholder(),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    descriptionText,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 16,
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Цена: ${price}₽',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Icon(icon, size: 40),
        ],
      ),
    );
  }
}