import 'package:flutter/material.dart';

class MyCard extends StatelessWidget {
  final double balance;
  final int month;
  final int year;
  final int password;
  final color;
  MyCard({
    required this.balance,
    required this.month,
    required this.year,
    required this.password,
    required this.color
  });
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Container(
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(36)
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10,),
              Text('Balance',style: TextStyle(color: Colors.white,fontSize: 20),),
              SizedBox(height: 15,),
              Text('\$ ${balance}',style: TextStyle(color: Colors.white,fontSize: 36),),
              SizedBox(height: 25,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(password.toString(),style: TextStyle(color: Colors.white,fontSize: 20),),
                  Text('${month.toString()}/${year.toString()}',style: TextStyle(color: Colors.white,fontSize: 20),),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
