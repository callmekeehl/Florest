import 'package:florest/constants/colors.dart';
import 'package:florest/constants/plant_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isSelected = false;
  int selectedIndex = 0;

  List <String> _imageList = [
    "assets/images/plant1.png",
    "assets/images/plant2.png",
    "assets/images/plant3.png",
    "assets/images/plant4.png"
  ];

  List <String> _plantName = [
    plant1,
    plant2,
    plant3,
    plant4
  ];

  List <String> _priceList = [
    "16.00",
    "24.00",
    "30.50",
    "19.00"
  ];
  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    void _selectItem (int index){
      setState(() {
        selectedIndex = index;
        isSelected = !isSelected;
      });
    }

    return Scaffold(
      backgroundColor: primaryColor,
      body: Stack(
        children: [
          Container(
            color: primaryColor,
          ),

          // Sidebar container positinned
          Positioned(
            left: 0,
              top: media.height * 0.16,
              child: Container(
                padding: EdgeInsets.only(left: 30),
                height: media.height / 1.3,
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20))
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(
                      onTap: ()=>{
                        _selectItem(0)
                      },
                      child: _buildNavItem("assets/images/plant1.png", 0),
                    ),
                    GestureDetector(
                      onTap: ()=>{
                        _selectItem(1)
                      },
                      child: _buildNavItem("assets/images/plant2.png", 1),
                    ),
                    GestureDetector(
                      onTap: ()=>{
                        _selectItem(2)
                      },
                      child: _buildNavItem("assets/images/plant3.png", 2),
                    ),
                    GestureDetector(
                      onTap: ()=>{
                        _selectItem(3)
                      },
                      child: _buildNavItem("assets/images/plant4.png", 3),
                    ),
                  ],
                ),
              )),

          // render container
          Positioned(
            top: media.height * 0.15,
            left: 150,
              child: Container(
                height: media.height * 0.8,
                width: media.width * 0.7,
                decoration: BoxDecoration(
                  color: Colors.transparent
                ),
                child: Stack(
                  children: [
                    Container(),
                    Positioned(
                      top: 0,
                        left: media.width / 5,
                        child: Container(
                          height: media.height * 0.4,
                          width: media.width * 0.8,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            image: DecorationImage(image: AssetImage(_imageList[selectedIndex]), fit: BoxFit.cover)
                          ),
                        )
                    ),
                    Positioned(
                      bottom: 0,
                        left: media.width / 20,
                        child: Container(
                          height: media.height/ 2.5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(_plantName[selectedIndex], style: TextStyle(fontSize: 25, color: textColor, fontWeight: FontWeight.w900),),
                              Text("\$" + _priceList[selectedIndex], style: TextStyle(color: textColor, fontSize: 25, fontWeight: FontWeight.bold),),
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
                              ),
                              Text("Succulents from the\nTilanasia family are\nsame of the easiest to\n"
                                  "care for - outside of\nan occasional missing",
                              style: TextStyle(color: Colors.white, fontSize: 17),
                              )
                            ],
                          ),
                        )),
                  ],
                ),
              )),
          Positioned(
            top: media.height * 0.07,
            width: media.width,
            child:
            // appbar row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                        onPressed: (){
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back_ios, color: Colors.white,)),
                    Text("Back", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),),

                  ],
                ),
                Row(
                  children: [
                    SvgPicture.asset("assets/icons/search.svg", color: Colors.white,),
                    SizedBox(width: 30,),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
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
            ),)

        ],
      ),
    );
  }

  Widget _buildNavItem(String image, int index){
    return Container(
        height: 120,
        width: 120,
        decoration: BoxDecoration(
            color: selectedIndex == index? primaryColor : Colors.transparent,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover)
        )
    );
  }
}
