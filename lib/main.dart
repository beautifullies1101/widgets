import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

// Список кофе
List<String> items = [
  "Americano",
  "Cappucino",
  "Matcha Tea",
  "Green Tea",
  "Vanilla Latte",
  "Espresso",
  "Mocha",
  "Iced Coffee",
];
List<String> descriptions = [
  "Эспрессо с нежным молоком",
  "Эспрессо с молочной пеной",
  "Эспрессо, молоко и карамель",
  "Классический чёрный кофе",
  "Двойной эспрессо с молоком",
  "Кофе с шоколадом и молоком",
  "Холодный кофе длительного заваривания",
  "Латте с ванильным сиропом",
  ];
  Цена
  List<int> prices = [1600,1500,1900,1300,1700,1800,1600,1800,];

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Starbucks", style: TextStyle(color: Colors.white)),
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          backgroundColor: const Color.fromARGB(255, 18, 65, 35),
          centerTitle: true,
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 16),
            Icon(Icons.more_vert, color: Colors.white),
            SizedBox(width: 16),
          ],
        ),

        body: ListView.separated(
          itemCount: items.length,

          itemBuilder: (context, index) {
            return ListTile(
              title: Text(items[index], style: const TextStyle(fontSize: 16)),

              subtitle:  Text(
                 "${descriptions[index]}\n${prices[index]} ₸",
                style: const TextStyle(fontSize: 12),
              ),

              leading: CircleAvatar(
                backgroundColor: const Color.fromARGB(255, 18, 65, 35),
                child: const Icon.coffee, color: Colors.white),
                ),
              ),

              trailing: const Icon(
                Icons.shopping_cart,
                color: Color.fromARGB(255, 18, 65, 35),
              ),

              onTap: () {
                print("Выбран кофе: ${items[index]}");
                print("Цена: ${prices[index]} ₸"
              },
            );
          },

          separatorBuilder: (context, index) {
            return const Divider(height: 1);
          },
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("Нажата кнопка корзины");
          },
          backgroundColor: const Color.fromARGB(255, 18, 65, 35),
          child: const Icon(Icons.shopping_cart, color: Colors.white),
        ),
      ),
    );
  }
}
