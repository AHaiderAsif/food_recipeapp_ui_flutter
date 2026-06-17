import 'package:flutter/material.dart';
import 'package:food_recipe/Models/categories_recipe.dart';
import 'package:food_recipe/Models/ingredients.dart';
import 'package:food_recipe/Models/recipe_model.dart';
import 'package:iconsax/iconsax.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ItemsDetail extends StatelessWidget {
  final int index;
  final bool isSelected;
  const ItemsDetail({super.key, required this.index, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SizedBox(
        height: size.height,
        child: Stack(
          children: [
            Container(
              height: size.height * 0.55,
              width: size.width,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(recipeItems[index].image), fit: BoxFit.cover),
              ),
            ),

            Positioned(
              top: 40,
                left: 10,
                child: Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black45
                  ),
                  child: InkWell(
                    onTap: (){
                      Navigator.pop(context);
                    },
                      child: Center(child: Icon(Iconsax.arrow_left, color: Colors.white,size: 20,))),
                )),
            Positioned(
              bottom: 0,
                child: Container(
                  height: size.height * 0.50,
                  width: size.width,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topRight: Radius.circular(40))
                  ),

                    child:   Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          SizedBox(height: 10,),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                backgroundImage: NetworkImage(recipeItems[index].owner),
                              ),
                              title: Text(recipeItems[index].ownerName, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),),
                              subtitle: Text('12 Recipes Shared', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black54)),
                              trailing:
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text('${recipeItems[index].rate}', style: TextStyle(fontWeight: FontWeight.bold),),
                                        SizedBox(width: 5,),
                                        ...List.generate(5, (starIndex) {
                                          return
                                            Icon(Icons.star, size: 14,
                                          color: starIndex < recipeItems[index].rate ? Colors.amber : Colors.grey.shade300,
                                          );
                                        }),
                                        ],
                                      ),
                                      SizedBox(height: 5,),
                                      Text('(${recipeItems[index].reviews} Reviews)', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500, fontSize: 11),)
                                    ],
                                  ),
                            ),

                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(recipeItems[index].name, style: TextStyle(color: Colors.black, fontSize: 17, fontWeight: FontWeight.w600),),
                            subtitle: Text('1 Bowl (${recipeItems[index].weight}g)', style: TextStyle(fontSize: 13, color: Colors.black45),),
                            trailing: Text('See details', style: TextStyle(color: Colors.green),),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              // 1. Expense Indicator
                              MyProgressIndicatorValue(
                                name: 'Carbs',
                                amount: "${recipeItems[index].carb}g",
                                percentage: '(75%)',
                                color: Colors.red,
                                data: 0.75, // 75% circle bharega
                              ),

                              // 2. Savings Indicator
                              MyProgressIndicatorValue(
                                name: 'Fat',
                                amount: "${recipeItems[index].fat}g",
                                percentage: '(40%)',
                                color: Colors.amber,
                                data: 0.40, // 40% circle bharega
                              ),

                              // 3. Investment Indicator
                              MyProgressIndicatorValue(
                                name: 'Protein',
                                amount: '${recipeItems[index].protein}g',
                                percentage: '30%',
                                color: Colors.blue,
                                data: 0.30, // 90% circle bharega
                              ),
                              MyProgressIndicatorValue(
                                name: 'Calories',
                                amount: '${recipeItems[index].calorie}g',
                                percentage: '60%',
                                color: Colors.green,
                                data: 0.60, // 90% circle bharega
                              ),
                            ],
                          ),

                          SizedBox(height: 4,),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text('Ingredients', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),),
                            trailing: Text('See details', style: TextStyle(color: Colors.green),),
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                ...List.generate(ingredients.length, (index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 15),
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                            color: ingredients[index].color,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(10),
                                            child: Image.asset(ingredients[index].image,fit: BoxFit.cover),
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        Text(ingredients[index].name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),),
                                      ],
                                    ),
                                  );
                                })
                              ],
                            ),
                          )
                        ],
                      ),
                    )

                )),

            Positioned(
              right: 22,
                bottom: size.height * 0.47 + 4,
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: isSelected ?  Colors.red : Colors.black,
                    shape: BoxShape.circle,
                   border: Border.all(
                     width: 2,
                     color: Colors.white70,
                   )
                  ),
                  child: Icon(Iconsax.heart, color: Colors.white, size: 22,),
                )),
            Positioned(
              bottom: size.height * 0.50,
                child: ClipPath(
                  clipper: ClipClipper(),
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      color: Colors.white,
                  
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }
}


class ClipClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.quadraticBezierTo(0, size.height,0,0);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}


class MyProgressIndicatorValue extends StatelessWidget {
  final String? name, amount;
  final String percentage;
  final Color color;
  final double data;

  const MyProgressIndicatorValue({
    super.key,
    required this.name,
    required this.amount,
    required this.percentage,
    required this.color,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 24, // ✨ Radius ko thora barha diya taake design saaf dikhe
      circularStrokeCap: CircularStrokeCap.round, // Corners ko round karne ke liye
      percent: data, // Kitna circle bharna hai (0.0 se 1.0)
      lineWidth: 8, // Line ki motai
      reverse: true, // Direction ulta karne ke liye jaisa screenshot me tha
      backgroundColor: color.withOpacity(0.2), // Halka background rang
      animation: true, // Smooth animation chalegi khulte waqt
      animationDuration: 500,
      restartAnimation: true,
      progressColor: color, // Bhare hue hisse ka rang

      // ⬆️ HEADER: Gol daire ke upar ka text
      header: Padding(
        padding: const EdgeInsets.only(bottom: 5),
        child: Text(
          name ?? '', // Agar name null ho to khali dikhaye
          style: TextStyle(
            color: Colors.black.withOpacity(0.6),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // ⬇️ FOOTER: Gol daire ke niche ke labels (Amount aur Percentage)
      footer: Padding(
        padding: const EdgeInsets.only(top: 5),
        child: RichText(
          text: TextSpan(
            children: [
              // Amount Text
              TextSpan(
                text: '$amount ',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              // Percentage Text (Matching Color ke sath)
              TextSpan(
                text: percentage,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}