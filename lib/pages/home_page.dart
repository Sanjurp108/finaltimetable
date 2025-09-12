
import 'package:flutter/material.dart';
import 'package:timeltableai/auth/auth_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  //logout method
  void logout() {
    //get auth service
    final _auth = AuthServices();
    _auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.spa, color: Colors.white, size: 40),
              Text(
                "ChatBro",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        shadowColor: Theme.of(context).colorScheme.primary,
        actions: [
          //log out button
          IconButton(
            onPressed: logout,
            icon: Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
