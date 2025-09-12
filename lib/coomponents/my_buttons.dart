import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final void Function()? onTap; //variable to store function
  final String text; //variable to store button name

  const MyButton({super.key , required this.text , required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
        ),
      
        //for padding margin
        padding: EdgeInsets.all(25),
        margin: EdgeInsets.symmetric(horizontal: 25),
      
        child: Center(
          child: Text(text),
        ),
      ),
    );
  }
}