import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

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
      home: const MyHomePage(title: 'Menu'),
      routes: <String, WidgetBuilder>{
        '/second': (BuildContext context) => SecondScreen(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant MyHomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 36),
            Row(
              children: [
                Spacer(),
                ClipRRect(
                  borderRadius: BorderRadius.circular(45),
                  child: Image.asset(
                    'assets/images/person.png',
                    height: 70,
                    width: 70,
                  ),
                ),
                SizedBox(width: 36.5),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                "Menu",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(height: 5),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.grey.withOpacity(0.5)),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.grey.withOpacity(0.5),
                ),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
              ),
            ),
            SizedBox(height: 55),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  MenuProduct(
                    image: 'assets/images/all.png',
                    text: "All",
                    borderColor: Color(0xFF784646),
                  ),
                  MenuProduct(image: 'assets/images/Ndole.png', text: "Ndole"),
                  MenuProduct(image: 'assets/images/Achu.png', text: "Achu"),
                ],
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.5),
              child: Text(
                "Promotions",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 5.5,
                vertical: 29,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          maxLines: 3,
                          'All commands above\n10k receives',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          maxLines: 2,
                          'A plate of Eru',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(55),
                    child: Image.asset(
                      'assets/images/Ellipse.png',
                      height: 110,
                      width: 109,
                    ),
                  ),
                ],
              ),
              width: 354,
              decoration: BoxDecoration(
                color: Color(0xFF784646),

                borderRadius: BorderRadius.circular(20),
              ),
            ),
            SizedBox(height: 27),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.5),
              child: Text(
                "Popular",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,

                children: [
                  MenuProductTwo(
                    price: "1000",
                    image: 'assets/images/Pile.png',
                    text: "Pile",
                  ),
                  SizedBox(width: 20),
                  MenuProductTwo(
                    price: "2000",
                    image: 'assets/images/Ekwang.png',
                    text: "Ekwang",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  final List<Product> products = [
    Product(
      title: "Okro soup",
      description: "Тесто, соус, моцарелла и базилик.",
      price: 450,
      rating: 4.6,
      image: "assets/images/Okro soup.png",
    ),
    Product(
      title: "Egussi",
      description: "Говяжья котлета, сыр, салат и соус.",
      price: 390,
      rating: 4.8,
      image: "assets/images/Egussi.png",
    ),
    Product(
      title: "Okok",
      description: "Курица, салат ромэн, сухарики и соус Цезарь.",
      price: 360,
      rating: 4.5,
      image: "assets/images/Okok.png",
    ),
    Product(
      title: "Snails",
      description: "Японский суп с лапшой, яйцом и свининой.",
      price: 580,
      rating: 4.9,
      image: "assets/images/Snails.png",
    ),
    Product(
      title: "Eru",
      description: "Ассорти из роллов с лососем и тунцом.",
      price: 890,
      rating: 4.8,
      image: "assets/images/Eru.png",
    ),
    Product(
      title: "Vegetables",
      description: "Сочный стейк с травами и картофелем.",
      price: 1200,
      rating: 4.9,
      image: "assets/images/Vegetables.png",
    ),
    Product(
      title: "Koki",
      description: "Сочные пельмени со сметаной.",
      price: 340,
      rating: 4.4,
      image: "assets/images/Koki.png",
    ),
    Product(
      title: "Sangs",
      description: "Маринованное мясо, жареное на углях.",
      price: 650,
      rating: 4.7,
      image: "assets/images/Sanga.png",
    ),
    Product(
      title: "Braised fish",
      description: "Традиционный суп со свеклой и мясом.",
      price: 300,
      rating: 4.5,
      image: "assets/images/Braised fish.png",
    ),
    Product(
      title: "Ekwang",
      description: "Пицца с сыром и колбасой пепперони.",
      price: 480,
      rating: 4.7,
      image: "assets/images/Ekwang.png",
    ),
    Product(
      title: "Ndole",
      description: "Нежный омлет с брокколи и томатами.",
      price: 270,
      rating: 4.3,
      image: "assets/images/Ndole.png",
    ),
    Product(
      title: "Porc soup",
      description: "Домашний суп с лапшой и зеленью.",
      price: 250,
      rating: 4.2,
      image: "assets/images/Porc soup.png",
    ),
    Product(
      title: "Plantains",
      description: "Курица с перцем и мексиканскими специями.",
      price: 550,
      rating: 4.6,
      image: "assets/images/Plantains.png",
    ),
    Product(
      title: "Cassava stick",
      description: "Баранина, рис и морковь в специях.",
      price: 490,
      rating: 4.8,
      image: "assets/images/cassava stick.png",
    ),
    Product(
      title: "Fufu",
      description: "Домашние сырники со сметаной и вареньем.",
      price: 300,
      rating: 4.5,
      image: "assets/images/Fufu.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final first12 = products.take(12).toList();
    final last3 = products.skip(products.length - 3).toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: true, // чтобы кнопка "назад" работала
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(45),
                  child: Image.asset(
                    'assets/images/person.png',
                    height: 70,
                    width: 70,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.5, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  child: Text(
                    "ALL DISHES OFFERED",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.brown,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 19),
                GridView.builder(
                  shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 1,
                  mainAxisSpacing: 1,
                ),
                itemCount: first12.length,
                itemBuilder: (ctx, index) {
                  return MenuProductThree(
                    title: products[index].title,
                    image: products[index].image,
                  );
                },
              ),

            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Accompaniement",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700,color: Colors.brown),
                ),
              ],
            ),
            SizedBox(height: 1,),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 1,
                mainAxisSpacing: 1,
              ),
              itemCount: last3.length,
              itemBuilder: (ctx, index) {
                return MenuProductThree(
                  title: last3[index].title,
                  image: last3[index].image,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class MenuProduct extends StatelessWidget {
  final String image;
  final String text;
  final Color? borderColor;

  const MenuProduct({
    super.key,
    required this.image,
    required this.text,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SecondScreen(), // Замените на ваш экран
          ),
        );
      },
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: borderColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                image,
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Text(
            text,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class MenuProductTwo extends StatefulWidget {
  final String image;
  final String text;
  final String price;
  final String? plus;

  const MenuProductTwo({
    super.key,
    required this.price,
    required this.image,
    required this.text,
    this.plus,
  });

  @override
  State<MenuProductTwo> createState() => _MenuProductTwoState();
}

class _MenuProductTwoState extends State<MenuProductTwo> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    widget.image,
                    height: 70,
                    width: 70,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 17),
                        child: Text(
                          widget.text,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          widget.price,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Icon(Icons.add_circle_outline, color: Colors.brown),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MenuProductThree extends StatelessWidget {
  final String image;
  final String title;

  const MenuProductThree({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SecondScreen(),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(15),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                image,
                height: 80,
                width: 95,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Product {
  final String title;
  final String description;
  final int price;
  final double rating;
  final String image;

  const Product({
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.image,
  });
}
