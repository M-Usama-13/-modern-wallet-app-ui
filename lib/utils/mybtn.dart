import 'package:flutter/material.dart';

class MyBtn extends StatelessWidget {
  final String icnPath;
  final String text;

  MyBtn({required this.icnPath, required this.text});

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        Center(
          child: Container(
            padding: EdgeInsets.all(20),
            height: 100,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey.shade400,
                      blurRadius: 20,
                      spreadRadius: 2
                  )
                ]
            ),
            child: Image.asset('lib/icons/$icnPath'),
          ),
        ),
        SizedBox(height: 10,),
        Text(text,style: TextStyle(color: Colors.grey[700],fontSize: 18),)
      ],
    );
  }
}
