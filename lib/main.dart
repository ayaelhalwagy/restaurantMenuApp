import 'package:flutter/material.dart';

void main() {
  runApp(const RestaurantMenuApp());
}

class RestaurantMenuApp extends StatefulWidget {
  const RestaurantMenuApp({super.key});

  @override
  State<RestaurantMenuApp> createState() => _RestaurantMenuAppState();
}

class _RestaurantMenuAppState extends State<RestaurantMenuApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        primarySwatch: Colors.orange,
        fontFamily: 'Georgia',
        cardColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black87),
          titleLarge: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primarySwatch: Colors.orange,
        fontFamily: 'Georgia',
        cardColor: const Color(0xFF1F1F1F),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF222222),
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          titleLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      themeMode: _themeMode,
      home: MenuPage(
        onToggleTheme: toggleTheme,
        isDark: _themeMode == ThemeMode.dark,
      ),
    );
  }
}

class MenuItem {
  final String name;
  final String description;
  final String image;
  final double price;

  const MenuItem({
    required this.name,
    required this.description,
    required this.image,
    required this.price,
  });
}

class MenuPage extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;

  const MenuPage({
    super.key,
    required this.onToggleTheme,
    required this.isDark,
  });

  final List<MenuItem> menuItems = const [
    MenuItem(
      name: 'Grilled Salmon',
      description: 'Fresh salmon with salad',
      image: 'images/salamon.jpg',
      price: 26.0,
    ),
    MenuItem(
      name: 'Pasta Primavera',
      description: 'Veggie pasta with herbs',
      image: 'images/spaghetti.jpg',
      price: 18.0,
    ),
    MenuItem(
      name: 'Margherita Pizza',
      description: 'Cheesy pizza with basil',
      image: 'images/pizza.jpg',
      price: 20.0,
    ),
    MenuItem(
      name: 'Chocolate Crepe',
      description: 'Sweet crepe with chocolate',
      image: 'images/crepe.jpg',
      price: 15.0,
    ),
    MenuItem(
      name: 'Beef Burger',
      description: 'Juicy beef patty with cheese',
      image: 'images/burger.jpg',
      price: 22.0,
    ),
    MenuItem(
      name: 'Broasted Chicken',
      description: 'Crispy chicken with fries',
      image: 'images/broast.jpg',
      price: 24.0,
    ),
    MenuItem(
      name: 'Caesar Salad',
      description: 'Fresh lettuce with chicken & parmesan',
      image: 'images/salade.jpg',
      price: 16.0,
    ),
    MenuItem(
      name: 'Tiramisu Cake',
      description: 'Coffee-flavored dessert with cocoa',
      image: 'images/cake.jpg',
      price: 14.0,
    ),
  ];

  int _getCrossAxisCount(double width) {
    if (width >= 800) {
      return 4;
    } else if (width >= 600) {
      return 3;
    } else {
      return 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('RESTAURANT MENU'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: _getCrossAxisCount(width),
        padding: const EdgeInsets.all(12),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: menuItems
            .map((item) => MenuCard(item: item, isDark: isDarkMode))
            .toList(),
      ),
    );
  }
}


class MenuCard extends StatelessWidget {
  final MenuItem item;
  final bool isDark;

  const MenuCard({super.key, required this.item, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final priceColor = isDark ? Colors.greenAccent.shade200 : Colors.deepOrange;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              child: Image.asset(
                item.image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 6, 10, 4),
            child: Text(
              item.name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black87,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              item.description,
              style: TextStyle(
                fontSize: 11,
                color: isDark ? Colors.white60 : Colors.grey[700],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
            child: Text(
              '\$${item.price}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: priceColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
