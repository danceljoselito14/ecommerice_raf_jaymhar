import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/providers/cart_provider.dart';
import 'package:shopping_app/screens/message_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final items = cart.cartItems.values.toList();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 35, 32, 32),
      appBar: AppBar(
        title: Text('Shopping Cart (${cart.itemCount})'),
        actions: [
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
        backgroundColor: const Color.fromARGB(255, 232, 41, 28),
        foregroundColor: Colors.white,
      ),
      body: items.isEmpty
          ? Center(child: Text('Your cart is empty', style: TextStyle(color: Colors.white),))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final product = item.product;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Image.asset(product.image, width: 85),
                          title: Text(product.name),
                          subtitle: Text(
                            '₱${product.price.toStringAsFixed(2)} x ${item.quantity}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  cart.decrementQuantity(product.id);
                                },
                                icon: Icon(
                                  Icons.remove_circle,
                                  size: 20,
                                ),
                              ),
                              Container(
                                height: 20,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Center(child: Text('${item.quantity}')),
                              ),
                              IconButton(
                                onPressed: () {
                                  cart.incrementQuantity(product.id);
                                },
                                icon: Icon(Icons.add_circle, size: 20),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        // Ginawa nating White ang background para lumitaw ang RED button
        color: Colors.white, 
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total: ₱${cart.totalPrice.toStringAsFixed(2)}',
              // Ginawa nating Black ang text para mabasa sa puting background
              style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                // ETO NA YUNG RED BUTTON NA GUSTO MO
                backgroundColor: const Color.fromARGB(255, 232, 41, 28), 
                foregroundColor: Colors.white, // Puting text para sa 'Checkout'
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: cart.cartItems.isEmpty
                  ? null
                  : () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: const Color.fromARGB(255, 232, 41, 28),
                          title: const Text('Order Successful!', style: TextStyle(color: Colors.white)),
                          content: const Text('Thank you, Ka-Basic!', style: TextStyle(color: Colors.white)),
                          actions: [
                            TextButton(
                              onPressed: () {
                                cart.clearCart();
                                Navigator.pop(context);
                              },
                              child: const Text('OK', style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      );
                    },
              child: const Text('Checkout'),
            ),
          ],
        ),
      ),
    );
  }
}
