import 'package:daraz/views/cart.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    List<ProductData> productList = [
      ProductData(
        image:
            "https://media.istockphoto.com/id/1454589703/photo/electric-fan-heater-in-the-cozy-home-interior.jpg?s=612x612&w=0&k=20&c=fPPzpcM0_Iqy9ykWGLJ9NINtKayaPxK654iEufe6Cz8=",
        productName: "Portable Warmer",
        price: 10,
        description: "GiveBest Portable Electric Space Heater with Thermostat, 1500W/750W Safe and Quiet Ceramic Heater Fan, Heat Up 200 Square Feet for Office Room Desk Indoor Use, Silver"
      ),
       ProductData(
        image:
            "https://www.ion8.co.uk/cdn/shop/files/B0BS6W16GV.MAIN_ab71e15a-e622-42ea-a8ab-966b6894c306.jpg?v=1750935413&width=1946",
        productName: "Water bottel",
        price: 500,
        description: "Hydro Flask Water Bottle - Insulated Stainless Steel - Non Spill, Leakproof in 24 Oz Black"
      ),
       ProductData(
        image:
            "https://lk.spaceylon.com/cdn/shop/files/Sal_Saffron_-_Vitamin_E_Rich_-_Ultra-Nourishing_Rich_Facial_Cream_-_50g_-_Spa_Ceylon_Sri_Lanka-4365066.jpg?v=1755604653&width=1445",
        productName: "Face cream",
        price: 750,
        description: "Sal & Saffron - Vitamin E Rich - Ultra-Nourishing Rich Facial Cream - – Spa Ceylon Sri LankaBrand: SPA CEYLON AUSTRALIA"
      ),
       ProductData(
        image:
            "https://www.dotandkey.com/cdn/shop/files/1e.jpg?v=1760127117&width=700",
        productName: "Lip balm",
        price: 200,
        description: "Aquaphor Lip Repair Stick with Jojoba Oil and Shea Butter, Moisturizing Lip Balms, Fragrance Free and Paraben Free, Holiday Gifts for Self Care, 0.17 Oz Stick, Pack of 4"
      ),
       ProductData(
        image:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaa0h7AnNYbmJ37nskKQGLtHRuT8EbqF5xxw&s",
        productName: "Wine Glass",
        price: 1500,
        description: "JoyJolt Layla Italian Red Wine Glasses, Set of 4, 17 oz Clear – Made in Europe"
      ),
       ProductData(
        image:
            "https://media.istockphoto.com/id/1454589703/photo/electric-fan-heater-in-the-cozy-home-interior.jpg?s=612x612&w=0&k=20&c=fPPzpcM0_Iqy9ykWGLJ9NINtKayaPxK654iEufe6Cz8=",
        productName: "Portable Warmer",
        price: 10,
        description: "Electric Lunch Box Food Heater, 80W Portable Warmer for Car Truck Work with 304 Stainless Steel Container, 12V/24V/110V Green Heated Lunch Box Suitable for Ideal Driver/Work/Gift"
      ),
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Manish Shrestha",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
            GridView.builder(
                 padding: const EdgeInsets.all(12),
                    shrinkWrap: true,           
                  physics: NeverScrollableScrollPhysics(),  
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,   
                  childAspectRatio: 0.7,    
                  crossAxisSpacing: 12,
                   mainAxisSpacing: 12,
          ),
          itemCount: productList.length,
          itemBuilder: (context, index) {
            final e = productList[index];
            return GestureDetector(
        onTap: () => 
        Navigator.push(context, MaterialPageRoute(builder: (context)=> Cart(productList[index]))),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                blurRadius: 5,
                color: Colors.black12,
                spreadRadius: 2,
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.network(
                    e.image!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  e.productName ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Rs ${e.price}"),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
            );
          },
        )
        
         
             
          ],
        ),
      ),
    );
  }
}

class ProductData {
  String? image;
  String? productName;
  int? price;
  String? description;
  ProductData({this.image, this.productName, this.price,this.description});
}
