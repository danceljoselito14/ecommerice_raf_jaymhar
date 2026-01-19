// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:shopping_app/providers/cart_provider.dart';
// import 'package:shopping_app/screens/cart_screen.dart';
// import 'package:shopping_app/screens/message_screen.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final cart = Provider.of<CartProvider>(context);

//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 35, 32, 32),
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         backgroundColor: const Color.fromARGB(255, 232, 41, 28),
//         foregroundColor: Colors.white,
//         title: const Text('Home'),
//         actions: [
//           Stack(
//             children: [
//               IconButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const CartScreen()),
//                   );
//                 },
//                 icon: const Icon(Icons.shopping_bag),
//               ),
//               if (cart.itemCount > 0)
//                 Positioned(
//                   right: 8,
//                   top: 8,
//                   child: CircleAvatar(
//                     radius: 10,
//                     backgroundColor: Colors.white,
//                     child: Text(
//                       '${cart.itemCount}',
//                       style: const TextStyle(color: Colors.red, fontSize: 12),
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//           IconButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const MessageScreen()),
//               );
//             },
//             icon: const Icon(Icons.message),
//           ),
//         ],
//       ),
//       body: Stack(
//         children: [

//           Container(
//             width: double.infinity,
//             height: double.infinity,
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage('assets/images/background.jpg'),
//                 fit: BoxFit.cover,
//                 colorFilter: ColorFilter.mode(
//                   Colors.black54,
//                   BlendMode.darken,
//                 ),
//               ),
//             ),
//           ),

//           Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Image.asset(
//                   'assets/pns_app/pnscopy.png',
//                   width: 200,
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/models/product.dart';
import 'package:shopping_app/providers/cart_provider.dart';
import 'package:shopping_app/screens/cart_screen.dart';
import 'package:shopping_app/screens/message_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // MY PRODUCT LIST
  final List<Product> products = [
    Product(
      id: '1',
      name: 'Basic Tot in White',
      price: 400,
      image: 'assets/images/tot1.png',
    ),
    Product(
      id: '2',
      name: 'Basic Tot in Black',
      price: 400,
      image: 'assets/images/tot2.png',
    ),
    Product(
      id: '3',
      name: 'Basic BLCK Scent',
      price: 450,
      image: 'assets/images/perfum1.png',
    ),
    Product(
      id: '4',
      name: 'Basic WHITE Scent',
      price: 450,
      image: 'assets/images/perfum2.png',
    ),
    Product(
      id: '5',
      name: 'Basic Daily Short Acid',
      price: 500,
      image: 'assets/images/short1.png',
    ),
    Product(
      id: '6',
      name: 'Basic Daily Short Beige',
      price: 500,
      image: 'assets/images/short2.png',
    ),
    Product(
      id: '7',
      name: 'Basic Rocket White',
      price: 1500,
      image: 'assets/images/hoodie1.png',
    ),
    Product(
      id: '8',
      name: 'Basic Rocket Black',
      price: 1500,
      image: 'assets/images/hoodie2.png',
    ),
    Product(
      id: '9',
      name: 'Basic White',
      price: 500,
      image: 'assets/images/tshirt1.png',
    ),
    Product(
      id: '10',
      name: 'Basic Blue',
      price: 500,
      image: 'assets/images/tshirt2.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 35, 32, 32),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 232, 41, 28),
        foregroundColor: Colors.white,
        title: SizedBox(
          height: 40,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search...',
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10),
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
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
                icon: const Icon(Icons.shopping_bag),
              ),
              if (cart.itemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.white,
                    child: Text(
                      '${cart.itemCount}',
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MessageScreen()),
              );
            },
            icon: const Icon(Icons.message),
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/3background.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.8),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Image.asset(product.image, fit: BoxFit.contain),
                      ),
                    ),
                    Text(
                      product.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '₱${product.price.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              232,
                              41,
                              28,
                            ),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            cart.addToCart(product);
                            final snackBar = SnackBar(
                              elevation: 0,
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: Colors.transparent,
                              content: AwesomeSnackbarContent(
                                title: 'Success!',
                                message: "${product.name} added to cart",
                                contentType: ContentType.success,
                              ),
                            );
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(snackBar);
                          },
                          child: const Text(
                            'Add to Cart',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
