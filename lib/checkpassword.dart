import 'package:flutter/material.dart';

Widget buildPasswordCriteria(String text, bool isMet) {
  return Row(
    children: [
      Container(
        height: 20,
        width: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isMet ? Colors.green : Colors.white,
          border: Border.all(color: Colors.grey),
        ),
        child: const Icon(Icons.check, color: Colors.white, size: 15),
      ),
      const SizedBox(width: 10),
      Text(text),
    ],
  );
}