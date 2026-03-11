import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DataFromFirestore extends StatelessWidget {
  final String documentId;
  final bool isEmail;
  const DataFromFirestore({
    super.key,
    required this.documentId,
    required this.isEmail,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(documentId)
          .snapshots(), 
      builder: (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
        if (snapshot.hasError) {
          return const Text("Something went wrong");
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            width: 150,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }

        if (snapshot.hasData && snapshot.data!.exists) {
          Map<String, dynamic> data =
              snapshot.data!.data() as Map<String, dynamic>;

          String displayValue = isEmail 
              ? (data['email'] ?? "No Email") 
              : (data['username'] ?? "No Username");

          return Text(
            displayValue,
            style: TextStyle(
              fontSize: isEmail ? 14 : 18, 
              fontWeight: isEmail ? FontWeight.normal : FontWeight.bold,
            ),
          );
        }

        return const Text("NULL");
      },
    );
  }
}