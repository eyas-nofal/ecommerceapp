import 'package:ecommerceapp/classes/products.dart';
import 'package:ecommerceapp/screens/checkout.dart';
import 'package:ecommerceapp/screens/profilepage.dart';
import 'package:ecommerceapp/shared/colors.dart';
import 'package:ecommerceapp/provider/cart.dart';
import 'package:ecommerceapp/screens/details_screen.dart';
import 'package:ecommerceapp/shared/appbar.dart';
import 'package:ecommerceapp/shared/data_fromfirestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final User? user = FirebaseAuth.instance.currentUser;
  final User? currentUser = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      drawer: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                UserAccountsDrawerHeader(
                  
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [buttonGreen, buttonGreen.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  
                  accountName: DataFromFirestore(
                    documentId: currentUser!.uid,
                    isEmail: false,
                  ),

                  accountEmail: DataFromFirestore(
                    documentId: currentUser!.uid,
                    isEmail: true,
                  ),

                  currentAccountPicture: const CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage("assets/img/imgprofile.JPG"),
                    backgroundColor: Colors.transparent,
                  ),
                ),
                ListTile(
                  title: const Text("Profile"),
                  leading: const Icon(Icons.person),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  title: const Text("Home"),
                  leading: const Icon(Icons.home),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  title: const Text("My products"),
                  leading: const Icon(Icons.add_shopping_cart),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Checkout()),
                    );
                  },
                ),
                ListTile(
                  title: const Text("About"),
                  leading: const Icon(Icons.help_center),
                  onTap: () {},
                ),
                ListTile(
                  title: const Text("Logout"),
                  leading: const Icon(Icons.exit_to_app),
                  onTap: () async {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        behavior: SnackBarBehavior.floating,

                        content: Text("Logging out..."),
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 2),
                      ),
                    );
                    Navigator.pop(context);

                    await Future.delayed(const Duration(milliseconds: 500));

                    await FirebaseAuth.instance.signOut();
                  },
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 30),
              child: const Text(
                "Developed by Eyas Nofal © 2026",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text("Home", style: TextStyle(color: Colors.white)),
        backgroundColor: appBarGreen,
        elevation: 0,
        actions: [Appbar(hideCart: false)],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.only(
          bottom: 25,
          right: 15,
          left: 15,
          top: 20,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: productsList.length,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Details(
                    productsList[index].imgPath,
                    productsList[index].price,
                    productsList[index].location,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Center(
                        child: Image.asset(
                          productsList[index].imgPath,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // السعر
                        Text(
                          "\$${productsList[index].price}",
                          style: const TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            final cart = context.read<Cart>();
                            cart.addItem(productsList[index]);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              // ignore: deprecated_member_use
                              color: appBarGreen.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.add,
                              color: appBarGreen,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
