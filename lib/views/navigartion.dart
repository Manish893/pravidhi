import 'package:daraz/views/account.dart';
import 'package:daraz/views/addto_cart.dart';
import 'package:daraz/views/cart.dart';
import 'package:daraz/views/home.dart';
import 'package:daraz/views/message.dart';
import 'package:daraz/views/profile_section.dart';
import 'package:flutter/material.dart';

class MNavigator extends StatefulWidget {
  const MNavigator({super.key});

  @override
  State<MNavigator> createState() => _MNavigatorState();
}

class _MNavigatorState extends State<MNavigator> {
  int myIndex = 0;
  List<Widget> widgetList = [
    const Home(),
    AddtoCart(),
   
   
     ProfileSection()
    
      ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widgetList[myIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            myIndex =  index;
          });
        },
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "home"),
        BottomNavigationBarItem(icon: Icon(Icons.card_giftcard),label: "card"),
        BottomNavigationBarItem(icon: Icon(Icons.people),label: "Profile")

        
      ]),
    );
  }
}