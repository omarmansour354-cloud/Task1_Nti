import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color mainColor = Color(0xff0A8DBB);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShopPage(),
    );
  }
}

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  int bottomIndex = 0;

  final List<Category> categories = [
    Category("Clothing", Icons.checkroom),
    Category("Electronics", Icons.devices),
    Category("Home", Icons.home),
    Category("Sports", Icons.sports_basketball),
    Category("Shoes", Icons.shopping_bag),
  ];

  final List<Product> products = [
    Product(
      "Wireless Earbuds",
      "\$49.99",
      "https://images.unsplash.com/photo-1606220945770-b5b6c2c55bf1?w=500",
    ),
    Product(
      "Denim Jacket",
      "\$75.00",
      "https://images.unsplash.com/photo-1542272604-787c3835535d?w=500",
    ),
    Product(
      "Smart Watch",
      "\$120.00",
      "https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=500",
    ),
    Product(
      "Headphones",
      "\$90.00",
      "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500",
    ),
    Product(
      "Sneakers",
      "\$110.00",
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500",
    ),
    Product(
      "Backpack",
      "\$35.00",
      "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,

      // 1 Scaffold
      child: Scaffold(
        // Drawer
        drawer: Drawer(
          child: ListView(
            children: const [
              DrawerHeader(
                decoration: BoxDecoration(color: mainColor),
                child: Center(
                  child: Text(
                    "ShopFlutter",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("Home"),
              ),
              ListTile(
                leading: Icon(Icons.favorite),
                title: Text("Favorites"),
              ),
              ListTile(
                leading: Icon(Icons.shopping_cart),
                title: Text("Cart"),
              ),
              ListTile(
                leading: Icon(Icons.person),
                title: Text("Account"),
              ),
            ],
          ),
        ),

        // 2 AppBar + 17 TabBar
        appBar: AppBar(
          backgroundColor: mainColor,
          foregroundColor: Colors.white,
          title: const Text(
            "ShopFlutter",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            // 12 Icon
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search),
            ),
          ],
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: "Products"),
              Tab(text: "Offers"),
            ],
          ),
        ),

        // 7 SingleChildScrollView
        body: SingleChildScrollView(
          // 4 Padding
          child: Padding(
            padding: const EdgeInsets.all(14),

            // 5 Column
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 14 TextFormField
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Search products...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // 6 PageView
                SizedBox(
                  height: 160,
                  child: PageView(
                    children: [
                      buildBanner(
                        title: "SUMMER SALE",
                        discount: "40% OFF",
                        image:
                            "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500",
                      ),
                      buildBanner(
                        title: "NEW ARRIVALS",
                        discount: "NEW ITEMS",
                        image:
                            "https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=500",
                      ),
                      buildBanner(
                        title: "BIG OFFER",
                        discount: "SAVE MORE",
                        image:
                            "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 11 Text
                const Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // 8 ListView.builder
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return CategoryCard(category: categories[index]);
                    },
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Featured Products",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // 17 TabBarView
                SizedBox(
                  height: 850,
                  child: TabBarView(
                    children: [
                      // 9 GridView.builder
                      GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.68,
                        ),
                        itemBuilder: (context, index) {
                          return ProductCard(product: products[index]);
                        },
                      ),

                      GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.68,
                        ),
                        itemBuilder: (context, index) {
                          return ProductCard(product: products[index]);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // 16 BottomNavigationBar
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: bottomIndex,
          selectedItemColor: mainColor,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            setState(() {
              bottomIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: "Search",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Account",
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBanner({
    required String title,
    required String discount,
    required String image,
  }) {
    // 19 Stack
    return Stack(
      children: [
        // 3 Container
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange.shade300,
            borderRadius: BorderRadius.circular(18),
          ),

          // 5 Row
          child: Row(
            children: [
              // 18 Expanded
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      discount,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // 15 ElevatedButton
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: mainColor,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("SHOP NOW"),
                    ),
                  ],
                ),
              ),

              // 18 Flexible
              Flexible(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),

                  // 13 NetworkImage
                  child: Image(
                    image: NetworkImage(image),
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),

        // 20 Positioned
        Positioned(
          top: 10,
          right: 15,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "SALE",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        // 20 Align
        const Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Icon(
              Icons.more_horiz,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    // 10 Card
    return Card(
      margin: const EdgeInsets.only(right: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Container(
        width: 90,
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              category.icon,
              color: mainColor,
              size: 35,
            ),
            const SizedBox(height: 8),
            Text(
              category.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    // 10 Card
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),

                // 13 NetworkImage
                child: Image(
                  image: NetworkImage(product.image),
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              product.price,
              style: const TextStyle(
                color: mainColor,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            SizedBox(
              width: double.infinity,
              height: 34,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart, size: 16),
                label: const Text(
                  "Add to Cart",
                  style: TextStyle(fontSize: 12),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Category {
  final String name;
  final IconData icon;

  Category(this.name, this.icon);
}

class Product {
  final String name;
  final String price;
  final String image;

  Product(this.name, this.price, this.image);
}