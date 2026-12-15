
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodie',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int cartCount = 0;
  String searchQuery = '';
  String selectedCategory = 'All';
  final ScrollController scrollController = ScrollController();
  final GlobalKey foodSectionKey = GlobalKey();
  List<Map<String, dynamic>> cartItems = [];

  

final List<Map<String, dynamic>> foods = [
  {
    'name': 'Burger',
    'price': 149,
    'rating': 4.5,
    'description': 'Juicy and cheesy burger',
    'category': 'Burger',
    'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
  },
  {
    'name': 'Pizza',
    'price': 299,
    'rating': 4.8,
    'description': 'Delicious cheesy pizza',
    'category': 'Pizza',
    'image': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400',
  },
  {
    'name': 'Pasta',
    'price': 199,
    'rating': 4.3,
    'description': 'Creamy Italian pasta',
    'category': 'Pasta',
    'image': 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=400',
  },
  {
    'name': 'Biryani',
    'price': 249,
    'rating': 4.7,
    'description': 'Aromatic chicken biryani',
    'category': 'Biryani',
    'image': 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=500',
  },
];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F3),

 appBar: AppBar(
  backgroundColor: Colors.deepOrange,
  foregroundColor: Colors.white,
  elevation: 4,
  title: const Row(
    children: [
      Icon(Icons.restaurant_menu, size: 28),
      SizedBox(width: 10),
      Text(
        'Foodie',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 23,
        ),
      ),
    ],
  ),
  actions: [
    Padding(
      padding: const EdgeInsets.only(right: 18),
      child: Row(
        children: [
          IconButton(
  icon: const Icon(Icons.shopping_cart_outlined),
  onPressed: () async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartScreen(
          cartItems: cartItems,
        ),
      ),
    );

    setState(() {
      cartCount = cartItems.fold(
        0,
        (sum, item) => sum + (item['quantity'] as int),
      );
    });
  },
),
          Text(
            '$cartCount',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  ],
),

      body: SingleChildScrollView(
 
  padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Delicious food,',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              'Delivered to your doorstep!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),
            Container(
  width: double.infinity,
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: Colors.deepOrange,
    borderRadius: BorderRadius.circular(18),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Hungry?',
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 5),
      const Text(
        'Order your favourite food now!',
        style: TextStyle(
          color: Colors.white,
          fontSize: 15,
        ),
      ),
      const SizedBox(height: 12),
      const Text(
        '🍔  🍕  🍝  🍗',
        style: TextStyle(fontSize: 28),
      ),
      const SizedBox(height: 15),

ElevatedButton(
  onPressed: () {
  Scrollable.ensureVisible(
    foodSectionKey.currentContext!,
    duration: const Duration(seconds: 1),
    curve: Curves.easeInOut,
  );
},
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: Colors.deepOrange,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  ),
  child: const Text('Order Now'),
),
    ],
  ),
),

const SizedBox(height: 20),

            TextField(
              onChanged: (value) {
  setState(() {
    searchQuery = value;
  });
},
              decoration: InputDecoration(
                hintText: 'Search your favourite food...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),
            const SizedBox(height: 10),

            Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
    CategoryItem(
      emoji: '🍔',
      name: 'Burger',
      isSelected: selectedCategory == 'Burger',
      onTap: () {
        setState(() {
          selectedCategory = 'Burger';
        });
      },
    ),
    CategoryItem(
      emoji: '🍕',
      name: 'Pizza',
      isSelected: selectedCategory == 'Pizza',
      onTap: () {
        setState(() {
          selectedCategory = 'Pizza';
        });
      },
    ),
    CategoryItem(
      emoji: '🍝',
      name: 'Pasta',
      isSelected: selectedCategory == 'Pasta',
      onTap: () {
        setState(() {
          selectedCategory = 'Pasta';
        });
      },
    ),
    CategoryItem(
      emoji: '🍛',
      name: 'Biryani',
      isSelected: selectedCategory == 'Biryani',
      onTap: () {
        setState(() {
          selectedCategory = 'Biryani';
        });
      },
    ),
  ],
),
            const SizedBox(height: 25),

            const Text(
              'Popular Food',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

           
        
            Container(
  key: foodSectionKey,
  child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: foods.where((food) {
  final matchesSearch = food['name']
      .toLowerCase()
      .contains(searchQuery.toLowerCase());

  final matchesCategory = selectedCategory == 'All' ||
      food['category'] == selectedCategory;

  return matchesSearch && matchesCategory;
}).length,
              gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
           mainAxisExtent: 330,

                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                final filteredFoods = foods.where((food) {
  final matchesSearch = food['name']
      .toLowerCase()
      .contains(searchQuery.toLowerCase());

  final matchesCategory = selectedCategory == 'All' ||
      food['category'] == selectedCategory;

  return matchesSearch && matchesCategory;
}).toList();

final food = filteredFoods[index];

                return Card(
                  color: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: Image.network(
    food['image'],
    height: 160,
    width: double.infinity,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return const SizedBox(
        height: 85,
        child: Center(
          child: Icon(Icons.fastfood, size: 40),
        ),
      );
    },
  ),
),


                        const SizedBox(height: 8),

                        Text(
                          food['name'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
  '₹${food['price']}',
  style: const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.deepOrange,
  ),
),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Icon(
      Icons.star,
      color: Colors.amber,
      size: 18,
    ),
    Text('${food['rating']}'),
  ],
),

const SizedBox(height: 4),

Text(
  food['description'],
  textAlign: TextAlign.center,
  style: const TextStyle(
    fontSize: 12,
    color: Colors.grey,
  ),
),


                        const SizedBox(height: 6),

                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                          final existingIndex = cartItems.indexWhere(
  (item) => item['name'] == food['name'],
);

if (existingIndex != -1) {
  cartItems[existingIndex]['quantity']++;
} else {
  cartItems.add({
    ...food,
    'quantity': 1,
  });
}

cartCount = cartItems.fold(
  0,
  (sum, item) => sum + (item['quantity'] as int),
);

                            });
                          },
                          style: ElevatedButton.styleFrom(
  backgroundColor: Colors.deepOrange,
  foregroundColor: Colors.white,
  elevation: 2,
  padding: const EdgeInsets.symmetric(
    horizontal: 30,
    vertical: 10,
  ),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
),
                          child: const Text('Add'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            ),
          ],
        ),
      ),
    );
  }
}


class CategoryItem extends StatelessWidget {
  final String emoji;
  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.emoji,
    required this.name,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: isSelected
                ? Colors.deepOrange
                : Colors.orange.shade100,
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 25),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: TextStyle(
              fontWeight:
                  isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}


class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartScreen({
    super.key,
    required this.cartItems,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    double totalPrice = 0;

    for (var food in widget.cartItems) {
      totalPrice += food['price'] * food['quantity'];
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: widget.cartItems.isEmpty
          ? const Center(
              child: Text('Your cart is empty!'),
            )
          : ListView.builder(
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final food = widget.cartItems[index];

                return Card(
  margin: const EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 6,
  ),
  elevation: 3,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  child: ListTile(
    contentPadding: const EdgeInsets.all(12),
    leading: ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        food['image'],
        width: 60,
        height: 60,
        fit: BoxFit.cover,
      ),
    ),
    title: Text(
      food['name'],
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 17,
      ),
    ),
    subtitle: Text(
      '₹${food['price']} × ${food['quantity']}',
    ),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: () {
            setState(() {
              if (food['quantity'] > 1) {
                food['quantity']--;
              }
            });
          },
        ),
        Text('${food['quantity']}'),
        IconButton(
          icon: const Icon(Icons.add_circle_outline),
          onPressed: () {
            setState(() {
              food['quantity']++;
            });
          },
        ),
        IconButton(
          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),
          onPressed: () {
            setState(() {
              widget.cartItems.removeAt(index);
            });
          },
        ),
      ],
    ),
  ),
);
              },
            ),
      bottomNavigationBar: widget.cartItems.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total Price: ₹$totalPrice',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(15),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Order placed successfully!',
                            ),
                          ),
                        );
                      },
                      child: const Text('Place Order'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

