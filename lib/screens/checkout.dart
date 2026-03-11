import 'package:ecommerceapp/provider/cart.dart';
import 'package:ecommerceapp/screens/details_screen.dart';
import 'package:ecommerceapp/shared/appbar.dart';
import 'package:ecommerceapp/shared/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Checkout extends StatefulWidget {
  const Checkout({super.key});

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  @override
  Widget build(BuildContext context) {
    final classInstancee = Provider.of<Cart>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Check Out"),
        backgroundColor: appBarGreen,
        actions: [Appbar(hideCart: true)],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              
              itemCount: classInstancee.cartItems.length,
              itemBuilder: (context, index) {
                    final item = classInstancee.cartItems[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      leading: Image.asset(
                        item.imgPath,
                      ),
                      title: Text(item.name),
                      subtitle: Text(
                        "${item.price}\$",
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                            IconButton(
                              color: Colors.red,
                            onPressed: () {
                              classInstancee.removeItem(item);
                            },
                            icon: Icon(Icons.remove_outlined),
                          ),
                          IconButton(
                            color: Colors.blue,
                            icon: Icon(Icons.arrow_forward_ios),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Details(
                                    item.imgPath,
                                    item.price,
                                    item.location,
                                  ),
                                ),
                              );
                            },
                          ),
                        
                        ],
                      ),

                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 35,
              right: 30,
              left: 30,
              top: 20,
            ),
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.payment),
              label: Text("Pay \$${classInstancee.total.toStringAsFixed(2)}"),
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonGreen,
                foregroundColor: Colors.white,
                elevation: 4,
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
