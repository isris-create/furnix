import 'package:flutter/material.dart';
import 'package:funix/components/product_widget.dart';
import 'package:funix/model/furniture_model.dart';
import 'package:funix/screens/product_detail.dart';
import 'package:funix/screens/profile.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    loadAvatar();
  }

  void loadAvatar() {
    final user = Supabase.instance.client.auth.currentUser;
    final meta = user?.userMetadata;

    if (meta != null && meta['avatar'] != null) {
      setState(() {
        avatarPath = meta['avatar'];
      });
    } else {
      // Default avatar if not set
      avatarPath = 'lib/images/7294794.jpg';
    }
  }

  String? avatarPath;
  //  list of products
  final List<FurnitureProduct> products = [
    FurnitureProduct(
      id: '001',
      name: 'Modern Sofa',
      description: 'Stylish modern sofa for your living room.',
      price: 349.99,
      imageUrl: 'lib/images/sofa.jpg',
      category: 'Sofa',
    ),
    FurnitureProduct(
      id: '002',
      name: 'Dining Table',
      description: 'Classic oak wood dining table.',
      price: 249.99,
      imageUrl: 'lib/images/dinning.jpg',
      category: 'Table',
    ),
    FurnitureProduct(
      id: '003',
      name: 'Bedside lamp',
      description: 'A beautiful and affordable lamp.',
      price: 199.99,
      imageUrl: 'lib/images/m.jpg',
      category: 'lamp',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      // appbar
      appBar: AppBar(
        leading: Row(
          children: [
            SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Profile()),
                );
              },
              child: CircleAvatar(
                backgroundImage: AssetImage(
                  avatarPath ?? 'lib/images/7294794.jpg',
                ),
              ),
            ),
          ],
        ),

        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Funix Furniture',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.black),
            onPressed: () {
              Navigator.pushNamed(context, '/Notifications');
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
            onPressed: () {
              Navigator.pushNamed(context, '/Cart');
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔹 Banner
          Container(
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: AssetImage('lib/images/dd.webp'),
                fit: BoxFit.cover,
              ),
            ),
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Style Your Space',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black54,
                        offset: Offset(1, 1),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/Discover');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Text(
                      'Shop Now',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔎 Search Bar
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/Search');
            },
            child: Container(
              height: 50,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  SizedBox(width: 20),
                  Icon(Icons.search, color: Colors.grey, size: 26),
                  SizedBox(width: 20),
                  Text(
                    'Search',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // 🛋️ Section title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Popular Products',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              TextButton(
                child: Text(
                  'All Products',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),

                onPressed: () {
                  Navigator.pushNamed(context, '/Discover');
                },
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 🛒 Products
          ...products.map((product) {
            return ProductCard(
              product: product,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetail(product: product),
                  ),
                );
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}
