import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food_recipe/Models/categories_recipe.dart';
import 'package:food_recipe/Models/recipe_model.dart';
import 'package:food_recipe/Views/items_detail.dart';
import 'package:iconsax/iconsax.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final List<IconData> navIcons = [
    Iconsax.home4,
    Iconsax.chart_2,
    Iconsax.heart,
    Iconsax.profile_circle
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      extendBody: true,
      backgroundColor: Color(0xfffdffff),
      bottomNavigationBar:
      Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ...List.generate(navIcons.length, (index) {
              bool isSelected = currentIndex == index;
              return GestureDetector(
                onTap: (){
                  setState(() {
                    currentIndex = index;
                  });
                },
                behavior: HitTestBehavior.opaque,
                child: SizedBox(width: 60,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(navIcons[index], color: isSelected ? Colors.green : null),
                      SizedBox(height: 4,),
                      AnimatedContainer(duration: Duration(milliseconds: 250),
                      height: 2,width: isSelected ? 24 : 0,
                        decoration: BoxDecoration(
                            color: isSelected ? Colors.green : null
                        ),
                      ),],
                  ),
                ),
              );
            })
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: ListView(

            children: [Column(
              children: [
                buildListTile(),
                SizedBox(height: size.height * 0.015),
                searchBar(),
                SizedBox(height: size.height * 0.015),
                menuList(),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ...List.generate(menuItems.length, (index) {
                        bool isSelected = currentIndex == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              currentIndex = index;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 0),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: isSelected
                                    ? LinearGradient(
                                  begin: Alignment.center,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Colors.green,
                                    Colors.green.shade300,
                                    Colors.green.shade200,
                                  ],
                                )
                                    : null,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                child: Text(
                                  menuItems[index],
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black87,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.04),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ...List.generate(recipeItems.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Stack(
                            children: [
                              GestureDetector(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context) {
                                return  ItemsDetail(index: index, isSelected: recipeItems[index].fav);
                                }));
                              },
                                child: Container(
                                  height: size.height * 0.26,
                                  width: size.width * 0.40,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(recipeItems[index].image),
                                      fit: BoxFit.cover,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.black87,
                                  ),
                                ),
                              ),

                              Positioned(
                                bottom: 0,
                                child: Container(
                                  height: size.height * 0.10,
                                  width: size.width * 0.40,
                                  decoration: BoxDecoration(
                                    color: Colors.black45,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                recipeItems[index].name,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            SizedBox(width: 10),
                                            Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 12,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                left: 2,
                                              ),
                                              child: Text(
                                                '${recipeItems[index].rate}',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          '1 bowl (${recipeItems[index].weight}g)',
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          '${recipeItems[index].calorie} Cal',
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                right: 5,
                                top: 5,
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                    color: recipeItems[index].fav
                                        ? Colors.red
                                        : Colors.black45,
                                  ),
                                  child: Center(
                                    child: IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        CupertinoIcons.heart,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                ListTile(
                  title: Text(
                    'Categories',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      fontSize: 17,
                    ),
                  ),
                  trailing: Text(
                    'See all',
                    style: TextStyle(fontSize: 12, color: Colors.green),
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
                SizedBox(height: size.height * 0.01),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ...List.generate(recipeCategory.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Column(
                            children: [
                              Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                  color: recipeCategory[index].color,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Image.asset(recipeCategory[index].image,fit: BoxFit.cover),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(recipeCategory[index].name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                SizedBox(height: 12,),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage('https://images.unsplash.com/photo-1577219491135-ce391730fb2c?auto=format&fit=crop&q=80&w=500'),
                  ),
                  title: Text('Gordon Ramsay', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),),
                  subtitle: Text('Expert Chef', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: Colors.black45),),
                ),
              ],
            ),],
          ),
        ),
      ),
    );
  }

  ListTile menuList() {
    return ListTile(
      title: Text(
        'Popular menus',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.black87,
          fontSize: 17,
        ),
      ),
      trailing: Text(
        'See all',
        style: TextStyle(fontSize: 12, color: Colors.green),
      ),
      contentPadding: EdgeInsets.zero,
    );
  }

  Container searchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xfff6f7fb),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search',
            hintStyle: TextStyle(
              color: Colors.black26,
              fontWeight: FontWeight.w500,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            prefixIcon: Icon(Icons.search, size: 28, color: Colors.black26),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  ListTile buildListTile() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        'Hello Ali,',
        style: TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
      ),
      subtitle: Text(
        'What do you want to eat today?',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black54,
        ),
      ),
      trailing: Stack(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(
              'https://img.magnific.com/free-photo/young-bearded-man-with-striped-shirt_273609-5677.jpg',
            ),
          ),

          Positioned(
            right: 0,
            top: 2,
            child: Container(
              height: 8,
              width: 8,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
