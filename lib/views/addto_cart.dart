import 'package:flutter/material.dart';
import 'package:daraz/views/cart_data.dart';
import 'package:daraz/views/home.dart'; // For ProductData

class AddtoCart extends StatefulWidget {
  const AddtoCart({super.key});

  @override
  State<AddtoCart> createState() => _AddtoCartState();
}

class _AddtoCartState extends State<AddtoCart> {
   
  List<int> quantities = [];

  @override
  void initState() {
    super.initState();
   
    quantities = List.generate(cartItems.length, (index) => 1);
  }

  @override
  Widget build(BuildContext context) {
    double totalPrice = 0;
    for (int i = 0; i < cartItems.length; i++) {
      totalPrice += (cartItems[i].price! * quantities[i]);
    }

    return Scaffold(
      appBar: AppBar(title: Text("My Cart")),

      body: cartItems.isEmpty
          ? Center(child: Text("Your cart is empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      return Card(
                        margin: EdgeInsets.all(8),
                        child: ListTile(
                          leading: Image.network(
                            item.image!,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item.productName!),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Rs ${item.price}"),
                              SizedBox(height: 5),
                              Row(
                                children: [
                            
                                  IconButton(
                                    icon: Icon(Icons.remove_circle_outline),
                                    onPressed: () {
                                      setState(() {
                                        if (quantities[index] > 1) {
                                          quantities[index]--;
                                        }
                                      });
                                    },
                                  ),
                                  Text("${quantities[index]}"),
                                  
                                  IconButton(
                                    icon: Icon(Icons.add_circle_outline),
                                    onPressed: () {
                                      setState(() {
                                        quantities[index]++;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                cartItems.removeAt(index);
                                quantities.removeAt(index);
                              });
                                           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Successfully remove the product"),backgroundColor: Colors.deepOrange,duration: Duration(seconds: 2),));
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),

                 
                Container(
                  padding: EdgeInsets.all(16),
                  color: Colors.grey[200],
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total:",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Rs $totalPrice",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
