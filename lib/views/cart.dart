import 'package:daraz/views/cart_data.dart';
import 'package:flutter/material.dart';
import 'package:daraz/views/home.dart';
import 'package:daraz/views/cart_data.dart';



class Cart extends StatelessWidget {
  final ProductData product;

  Cart(this.product);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text("Product Detail")),
      
 
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              product.image!,
              height: height * 0.45,
              width: double.infinity,
              fit: BoxFit.cover,  
            ),
            SizedBox(height: 20),
            Text(
              product.productName!,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Rs ${product.price}",
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            SizedBox(height: 20),
            Text(
              "About ${product.productName}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              product.description ?? "No description available",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 80),  
          ],
        ),
      ),

       
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(8),
        color: Colors.white,
        child: SizedBox(
          width: width * 0.9,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber[600],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              bool isAlreadyInCart = cartItems.any((p) => p.productName == product.productName);

              if(!isAlreadyInCart){
                
              cartItems.add(product);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Successfully added to cart"),backgroundColor: Colors.green,duration: Duration(seconds: 2),));

              }else{
                
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Product already in cart"),backgroundColor: Colors.deepOrange,duration: Duration(seconds: 2),));

              }

               
            },
            child: Text(
              "Add To Cart",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      
      
    );
  }
}
