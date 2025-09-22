import 'package:florest/constants/colors.dart';
import 'package:florest/constants/plant_name.dart';
import 'package:florest/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    // category dynamic list
    List <Widget> _catList = [
      _buildCatList("All", 0, "16"),
      _buildCatList("Outdoor", 1, "8"),
      _buildCatList("Indoor", 2, "4"),
      _buildCatList("Living Room", 3, "5")
    ];

    // scrollable list

    List <Widget> _scrollList = [
      _buildType(plant3, "assets/images/plant3.png"),
      _buildType(plant2, "assets/images/plant2.png"),
      _buildType(plant1, "assets/images/plant1.png"),
      _buildType(plant4, "assets/images/plant4.png"),

    ];

    return Scaffold(

      // Whole page wrapped in a stack
      body: Stack(
        children: [
          // background container of the stack
          Container(
            decoration: BoxDecoration(
              color: Colors.white
            ),
          ),

          // green banner container
          Positioned(
              top: 0,
              child: Container(
                height: media.height / 1.8,
                width: media.width,
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(bottomRight: Radius.circular(50)),
                  color: primaryColor
                ),
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // appbar row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("florest", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 25),),
                            Row(
                              children: [
                                SvgPicture.asset("assets/icons/search.svg", color: Colors.white,),
                                SizedBox(width: 30,),
                                Container(
                                  height: 40,
                                  width: 40,
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.7),
                                    shape: BoxShape.circle
                                  ),
                                  child: SvgPicture.asset("assets/icons/cart.svg", color: textColor, height: 20, width: 20,),
                                )
                              ],
                            )
                          ],
                        ),
                        
                        // Image container
                        Container(
                          margin: EdgeInsets.only(left: media.width /2.4),
                          height: media.height/3.4,
                          width: media.width /2,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage("assets/images/plant1.png"), fit: BoxFit.cover)
                          ),
                        ),
                      ],
                ),)
              )
          ),

          // Category list
          Positioned(
            bottom: media.height * 0.38,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                height: 70,
                width: media.width,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _catList.length,
                itemBuilder: (context, int index){
                  return _catList[index];
                }),)
          ),

          // top picks text container
          Positioned(
            top: media.height / 2.8,
              left: media.width / 30,
              child:
              // Title row
              Text("Top\npicks", style: TextStyle(color: textColor, fontSize: 80, fontWeight: FontWeight.w900, letterSpacing: 2, height: 0.9),)
          ),

          Positioned(
            bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 0),
                height: media.height /2.8,
                width: media.width,
                decoration: BoxDecoration(
                  color: Colors.transparent
                ),
                child: ListView.builder(
                  itemCount: _scrollList.length,
                    itemBuilder: (context, int index){
                  return GestureDetector(
                    onTap: ()=> {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> DetailScreen()))
                    },
                    child: _scrollList[index],
                  );
                })
              )),
        ],
      ),
    );
  }
  Widget _buildCatList(String label, int index, String roundNum){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 25,
            width: 25,
            decoration: BoxDecoration(
                color: index==0 ? Colors.black : Colors.grey,
                shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(roundNum, style: TextStyle(color: Colors.white),),
            ),
          ),
          Text(label, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: index == 0? Colors.black : Colors.grey),),
        ],
      ),
    );
  }

  Widget _buildType(String label, String image){
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            child: Container(
              height: 170,
              width: 350,
              padding: EdgeInsets.symmetric(horizontal: 43, vertical: 40),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(30), bottomLeft: Radius.circular(30)),
                  color: primaryColor
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(label, style: TextStyle(color: textColor, fontSize: 25, fontWeight: FontWeight.bold),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            height: 30,
                            width: 30,
                            margin: EdgeInsets.symmetric(horizontal: 5),
                            padding: EdgeInsets.all(4),
                            child: SvgPicture.asset("assets/icons/drop.svg", color: Colors.white,),
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: greyColor,
                                )
                            ),
                          ),
                          Container(
                            height: 30,
                            width: 30,
                            padding: EdgeInsets.all(4),
                            margin: EdgeInsets.symmetric(horizontal: 5),

                            child: SvgPicture.asset("assets/icons/temp.svg", color: Colors.white,),
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: greyColor,
                                )
                            ),
                          ),
                          Container(
                            height: 30,
                            width: 30,
                            padding: EdgeInsets.all(4),
                            margin: EdgeInsets.symmetric(horizontal: 5),

                            child: SvgPicture.asset("assets/icons/sun.svg", color: Colors.white,),
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: greyColor,
                                )
                            ),
                          ),
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),),
          Positioned(
            top: 20,
            child: Container(
              decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover)
              ),
              height: 140,
              width: 140,
            ),),

          Positioned(
              top: 40,
              right: 10,
              child:  Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),
                child: Icon(Icons.add, size: 60,),
              ))
        ],
      ),
    );
  }
}
