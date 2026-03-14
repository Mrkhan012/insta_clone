
import 'package:flutter/material.dart';

void showUnimplementedSnackbar(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Feature not implemented yet'),
      duration: Duration(seconds: 2),
    ),
  );
}
