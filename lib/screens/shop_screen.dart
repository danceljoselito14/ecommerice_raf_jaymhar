import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/models/product.dart';
import 'package:shopping_app/providers/cart_provider.dart';
import 'package:shopping_app/screens/cart_screen.dart';
import 'package:shopping_app/screens/message_screen.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';

class ShopScreen extends StatelessWidget {
  ShopScreen({super.key});

  //MY PRODUCT LIST
  final List<Product> products = [
    Product(id: '1', name: 'Basic Tot in White', price: 400, image: 'assets/images/tot1.png'),
    Product(id: '2', name: 'Basic Tot in Black', price: 400, image: 'assets/images/tot2.png'),
    Product(id: '3', name: 'Basic BLCK Scent', price: 450, image: 'assets/images/perfum1.png'),
    Product(id: '4', name: 'Basic WHITE Scent', price: 450, image: 'assets/images/perfum2.png'),
    Product(id: '5', name: 'Basic Daily Short Acid', price: 500, image: 'assets/images/short1.png'),
    Product(id: '6', name: 'Basic Daily Short Beige', price: 500, image: 'assets/images/short2.png'),
    Product(id: '7', name: 'Basic Rocket White', price: 1500, image: 'assets/images/hoodie1.png'),
    Product(id: '8', name: 'Basic Rocket Black', price: 1500, image: 'assets/images/hoodie2.png'),
    Product(id: '9', name: 'Basic White', price: 500, image: 'assets/images/tshirt1.png'),
    Product(id: '10', name: 'Basic Blue', price: 500, image: 'assets/images/tshirt2.png'),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 35, 32, 32),
      
      //APP BAR
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 232, 41, 28),
        foregroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 0),
          child: SizedBox(
            height: 40,

            //TEXT FIELD FOR SEARCH
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                contentPadding: EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 10,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartScreen()),
                  );
                },
                icon: Icon(Icons.shopping_bag),
              ),

              if (cart.itemCount > 0)
                Positioned(
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.white,
                    child: Text(
                      '${cart.itemCount}',
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),

          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MessageScreen()),
              );
            },
            icon: Icon(Icons.message),
          ),
        ],
      ),

      body: GridView.builder(
        padding: EdgeInsets.all(12),
        itemCount: products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: .9,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(product.image, fit: BoxFit.contain),
                ),
                Text(
                  product.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text('₱${product.price.toStringAsFixed(2)}'),
                Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 232, 41, 28), // Match your AppBar Red
                  foregroundColor: Colors.white, // Text color
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20), // Rounded corners
                  ),
                  ),
                    onPressed: () {
                      cart.addToCart(product);

                      const snackBar = SnackBar(
                  // awesome_snackbar
                  elevation: 0,
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.transparent,
                  content: AwesomeSnackbarContent(
                    title: 'Checked out!',
                    message:
                        "Your order is now in the cart",
                    contentType: ContentType.success,
                  ),
                );

                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(snackBar);

                    },
                    
                    child: Text('Add to Cart', style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255)), ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
