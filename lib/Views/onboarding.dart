import 'package:flutter/material.dart';
import 'package:food_recipe/Colors/colors.dart';
import 'package:food_recipe/Views/home.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        decoration: BoxDecoration(
          gradient: gradient,
        ),
        child: Column(
          children: [
           Container(
             height: size.height * 0.60,
             width: size.width,
             decoration: BoxDecoration(
               image: DecorationImage(image: AssetImage('assets/images/background 1.png'),
               fit: BoxFit.cover
               )
             ),
           ),
            SizedBox(height: size.height * 0.04,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text("Let's cook your own food\nand adjust your diet", style: TextStyle(fontSize: 27.8, fontWeight: FontWeight.w600),textAlign: TextAlign.center,),
            ),
            SizedBox(height: size.height * 0.02,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text("Don't be confused, Complete your nutritional\n needs by choosing food here!", style: TextStyle(fontSize: 15.2, fontWeight: FontWeight.w500, color: Colors.grey),textAlign: TextAlign.center,),
            ),
            SizedBox(height: size.height * 0.03,),
            GestureDetector(
              onTap: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: size.width,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                        end: Alignment.centerRight,
                        colors:[Colors.green, Colors.green.shade300, Colors.green.shade200 ]),
                    borderRadius: BorderRadius.circular(15)
                  ),
                  child: Center(child: Text('Get Started', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
