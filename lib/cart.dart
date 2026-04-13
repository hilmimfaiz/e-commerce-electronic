import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shop_hilmi/main.dart';
import 'package:shop_hilmi/payment_page.dart';

class CartService {
  static final CartService _instance = CartService._internal();

  factory CartService() {
    return _instance;
  }

  CartService._internal();

  List<Map<String, dynamic>> _cartItems = [];

  List<Map<String, dynamic>> get cartItems => _cartItems;

  Future<void> fetchCart(String userId) async {
    final String url = "$baseUrl/cart.php?user_id=$userId";
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['value'] == 1 && data['cart'] != null) {
          _cartItems = List<Map<String, dynamic>>.from(data['cart']);
          for (var item in _cartItems) {
            item['quantity'] = int.tryParse(item['quantity'].toString()) ?? 1;
            item['price'] =
                item['price'].toString();
          }
        } else {
          _cartItems = [];
        }
      }
    } catch (e) {
      print("Error fetching cart: $e");
      _cartItems = [];
    }
  }

  Future<void> addToCart(Map<String, dynamic> product) async {
    if (globalUserId == null) {
      return;
    }

    int existingIndex = _cartItems.indexWhere(
        (item) => item['product_id'].toString() == product['id'].toString());
    if (existingIndex >= 0) {
      _cartItems[existingIndex]['quantity'] =
          (_cartItems[existingIndex]['quantity'] ?? 1) + 1;
    } else {
      Map<String, dynamic> newProduct = Map.from(product);
      newProduct['product_id'] = product['id'];
      newProduct['quantity'] = 1;

      if (newProduct['promo'] != null &&
          newProduct['promo'].toString().isNotEmpty) {
        newProduct['price'] = newProduct['promo'];
      }
      _cartItems.add(newProduct);
    }

    try {
      await http.post(Uri.parse("$baseUrl/cart.php"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "action": "add",
            "user_id": globalUserId,
            "product_id": product['id']
          }));
    } catch (e) {
      print("Error syncing add to cart: $e");
    }
  }

  Future<void> removeFromCart(int index) async {
    if (index < 0 || index >= _cartItems.length) return;

    final item = _cartItems[index];
    _cartItems.removeAt(index);

    if (globalUserId != null) {
      try {
        await http.post(Uri.parse("$baseUrl/cart.php"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "action": "remove",
              "user_id": globalUserId,
              "product_id": item['product_id']
            }));
      } catch (e) {
        print("Error syncing remove from cart: $e");
      }
    }
  }

  Future<void> incrementQuantity(int index) async {
    if (index >= 0 && index < _cartItems.length) {
      _cartItems[index]['quantity'] = (_cartItems[index]['quantity'] ?? 1) + 1;

      if (globalUserId != null) {
        try {
          final item = _cartItems[index];
          await http.post(Uri.parse("$baseUrl/cart.php"),
              headers: {"Content-Type": "application/json"},
              body: jsonEncode({
                "action": "add",
                "user_id": globalUserId,
                "product_id": item['product_id']
              }));
        } catch (e) {
          print("Error incr: $e");
        }
      }
    }
  }

  void decrementQuantity(int index) {
    if (index >= 0 && index < _cartItems.length) {
      int currentQty = _cartItems[index]['quantity'] ?? 1;
      if (currentQty > 1) {
        _cartItems[index]['quantity'] = currentQty - 1;
      }
    }
  }

  void clearCart() {
    _cartItems.clear();
  }

  double getTotalPrice() {
    double total = 0;
    for (var item in _cartItems) {

      double price = double.tryParse(item['price'].toString()) ?? 0.0;
      int quantity = int.tryParse(item['quantity'].toString()) ?? 1;
      total += price * quantity;
    }
    return total;
  }

  int getItemCount() {
    return _cartItems.length;
  }
}

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartService _cartService = CartService();
  bool _isCheckingOut = false;

  Future<void> _checkout() async {
    if (globalUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please login first to checkout")),
      );
      return;
    }

    setState(() {
      _isCheckingOut = true;
    });

    const String url = "$baseUrl/checkout.php";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "user_id": globalUserId,
          "cart": _cartService.cartItems,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['value'] == 1) {
          _cartService.clearCart();

          if (mounted) {
            String paymentUrl = data['payment_url'];
            print('DEBUG: Payment URL received: $paymentUrl');

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PaymentPage(
                  paymentUrl: paymentUrl,
                ),
              ),
            );
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(data['message'] ?? "Checkout Failed")),
            );
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Server Error during checkout")),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCheckingOut = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green.shade400,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: _cartService.cartItems.isEmpty
          ? const Center(
              child: Text("Your cart is empty"),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: _cartService.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = _cartService.cartItems[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  image: DecorationImage(
                                    image: NetworkImage(item['images'] ?? ''),
                                    fit: BoxFit.cover,
                                    onError: (exception, stackTrace) {},
                                  ),
                                ),
                                child: item['images'] == null
                                    ? const Icon(Icons.image_not_supported)
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['name'] ?? 'Product',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Rp ${item['price']}",
                                      style: const TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              _cartService
                                                  .decrementQuantity(index);
                                            });
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: Colors.grey),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            padding: const EdgeInsets.all(4),
                                            child: const Icon(Icons.remove,
                                                size: 16),
                                          ),
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12),
                                          child: Text(
                                            "${item['quantity']}",
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),

                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              _cartService
                                                  .incrementQuantity(index);
                                            });
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: Colors.grey),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            padding: const EdgeInsets.all(4),
                                            child:
                                                const Icon(Icons.add, size: 16),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.grey),
                                onPressed: () {
                                  setState(() {
                                    _cartService.removeFromCart(index);
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total:",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Rp ${_cartService.getTotalPrice().toStringAsFixed(0)}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              (_isCheckingOut || _cartService.cartItems.isEmpty)
                                  ? null
                                  : _checkout,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade400,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: _isCheckingOut
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : const Text(
                                  "Checkout",
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.white),
                                ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
