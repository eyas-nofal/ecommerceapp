import 'package:ecommerceapp/provider/cart.dart';
import 'package:ecommerceapp/screens/checkout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Appbar extends StatelessWidget {
final bool hideCart;

  const Appbar({super.key, this.hideCart = false});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if(!hideCart)
        Stack(
          children: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Checkout()),
                );
              },
              icon: Icon(Icons.add_shopping_cart_sharp),
            ),
            Positioned(
              bottom: 22,
              child: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Color.fromARGB(160, 164, 255, 193),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  "${context.select<Cart, int>((c) => c.itemCount)}",
                  style: const TextStyle(color: Colors.black, fontSize: 12),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            "\$${context.select<Cart, String>((c) => c.total.toStringAsFixed(2))}",
            style: const TextStyle(color: Colors.black, fontSize: 15),
          ),
        ),
      ],
    );
  }
}
