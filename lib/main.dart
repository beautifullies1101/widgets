import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

// Список контактов
List<String> items = [
  "Jensen Huang",
  "Elon Musk",
  "Warren Buffett",
  "Item 4",
  "Item 5",
  "Item 6",
  "Item 7",
  "Item 8",
];

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "SmartCastle",
            style: TextStyle(color: Colors.white),
          ),
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          backgroundColor: const Color.fromARGB(255, 26, 71, 150),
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

              subtitle: const Text(
                "+7 999 999 99 99",
                style: TextStyle(fontSize: 12),
              ),

              leading: CircleAvatar(
                backgroundColor: const Color.fromARGB(255, 26, 71, 150),
                child: Text(
                  items[index][0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),

              trailing: const Icon(
                Icons.phone,
                color: Color.fromARGB(255, 26, 71, 150),
              ),

              onTap: () {
                print("Выбран контакт: ${items[index]}");
              },
            );
          },

          separatorBuilder: (context, index) {
            return const Divider(height: 1);
          },
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("Нажата кнопка звонка");
          },
          backgroundColor: const Color.fromARGB(255, 26, 71, 150),
          child: const Icon(Icons.phone, color: Colors.white),
        ),
      ),
    );
  }
}
