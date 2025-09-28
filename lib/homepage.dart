
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:wallet_app_ui/utils/mybtn.dart';
import 'package:wallet_app_ui/utils/mycard.dart';
import 'package:wallet_app_ui/utils/mytile.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);
  final _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        backgroundColor: Colors.pink[200],
        child: Icon(Icons.monetization_on,
        size: 24,),
      ),
     bottomNavigationBar: BottomAppBar(
       color: Colors.grey[200],
       child: Padding(
         padding: const EdgeInsets.symmetric(vertical: 10.0),
         child: Row(
           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
           children: [
             Icon(Icons.home,size: 36,color: Colors.greenAccent[400],),
             Icon(Icons.settings,size: 36,color: Colors.greenAccent[400],),
           ],
         ),
       ),
     ),
        backgroundColor: Colors.grey[300],
        body:SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 5),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Text('My',
                            style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold
                            ),),
                          Text(' Wallet',
                            style: TextStyle(
                              fontSize: 26,
                            ),),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.circular(20  )
                        ),
                        child: IconButton(onPressed: (){},
                            icon: Icon(Icons.add)),
                      )
                    ],
                  ),
              ),
              SizedBox(height: 15,),
              Container(
                height: 210,
                child: PageView(
                  controller: _controller,
                  scrollDirection: Axis.horizontal,
                 children: [
                   MyCard(balance: 5450.60, month: 11, year: 24, password: 1234567, color: Colors.blueAccent),
                   MyCard(balance: 1250.60, month: 11, year: 24, password: 1234567, color: Colors.blue),
                   MyCard(balance: 50.60, month: 11, year: 24, password: 1234567, color: Colors.green),
                 ],
                ),


              ),
              SizedBox(height: 10,),
              SmoothPageIndicator(controller: _controller, count: 3,effect: ExpandingDotsEffect(
                activeDotColor: Colors.green,
                dotColor: Colors.greenAccent,
                dotHeight: 10,
                dotWidth: 20,
                expansionFactor: 3,
                radius: 5,
              ),),
              SizedBox(height: 25 ,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween ,
                  children: [
                    MyBtn(icnPath: 'send-money.png', text: 'Send'),
                    MyBtn(icnPath: 'bill.png', text: 'Bills'),
                    MyBtn(icnPath: 'credit-card.png', text: 'Credit'),
                  ],
                ),
              ),
              SizedBox(height: 25,),
              MyTile(),

            ],
          ),
        ),
    );
  }
}
