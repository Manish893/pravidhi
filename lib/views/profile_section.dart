import 'package:flutter/material.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text("Profile section",style: TextStyle(fontWeight: FontWeight.bold),),
      centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 20,),
          Center(
            child: Container(
              height: 125,
              width: 125,
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle
              ),
              child: Icon(Icons.person_outline_sharp,size: 50,color: Colors.white,),
            ),
          ),
          SizedBox(height: 20,),
          Text("Manish shrestha"),
          SizedBox(height: 20,),
                  Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10), 
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),  
              borderRadius: BorderRadius.circular(8), 
            ),
            child: Row(
              children: [
                Text(
                  "About us",
                  style: TextStyle(fontSize: 16),
                ),
                Spacer(),
                Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
        ),

        
          Padding(padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12,vertical:10 ),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8)
            ),
            child: Row(children: [
              Text("Contact us"),
              Spacer(),
              Icon(Icons.arrow_forward_ios)
            ],),
          ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12,vertical:10 ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8)
              ),
              child: Row(children: [
                Text("Change Password"),
                 Spacer(),
                 Icon(Icons.arrow_forward_ios)
              ],),
            ),
          ),
          SizedBox(
            height: 40,
            width:width *0.6 ,
            child: ElevatedButton(onPressed: ( ){}, child: Text("LogOut"),style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10)
              ),
              backgroundColor: Colors.amber,
              foregroundColor: Colors.white,),),
          )
        
        ],
      ),
    );
  }
}