import 'package:burger/widgets/model.dart';
import 'package:burger/widgets/qty.dart';
import 'package:burger/widgets/toggel.dart';
import 'package:flutter/material.dart';

class Bodydrinks extends StatefulWidget {
  const Bodydrinks({super.key});

  @override
  State<Bodydrinks> createState() => _BodydrinksState();
}

int selectedIndex = 0;

class _BodydrinksState extends State<Bodydrinks> {
  late PageController _controller;
  double currentpage = 0;

  @override
  void initState() {
    _controller = PageController(
      viewportFraction: 0.5,
      initialPage: selectedIndex,
    );
    _controller.addListener(() {
      setState(() {
        currentpage = _controller.page ?? 1;
      });
    });
    super.initState();
  }

  final drinks = DrinkModel.drinks;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Stack(
            children: [
              PageView.builder(
                controller: _controller,
                itemCount: drinks.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final scale = 1 - (currentpage - index).abs() * 1;
                  final translatey = (currentpage - index).abs() * 400;
                  return Transform.translate(
                    offset: Offset(translatey, 0),
                    child: Transform.scale(
                      scale: scale.clamp(0.5, 1.0),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              SizedBox(
                                height: 800,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                      _controller.animateToPage(
                                        index,
                                        duration: Duration(microseconds: 500),
                                        curve: Curves.elasticIn,
                                      );
                                    });
                                  },
                                  child: Image.asset(
                                    drinks[index].image,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 195,
                                left: 0,
                                right: 0,
                                child: Image.asset('images/Ellipse 2.png'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              Positioned(
                top: 60,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          drinks[currentpage.round()].name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(drinks[currentpage.round()].title),
                      ],
                    ),
                    Text(
                      "E ${drinks[currentpage.round()].price}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                bottom: 140,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(4, (index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black87),
                            color: selectedIndex == index
                                ? Colors.amberAccent
                                : Colors.white,
                          ),

                          child: Icon(
                            Icons.align_vertical_center_sharp,
                            color: selectedIndex == index
                                ? Colors.white
                                : Colors.black54,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),

              // SizedBox(height: 30),
              Positioned(
                left: 0,
                right: 0,
                bottom: 45,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Toggel()),
                    SizedBox(width: 20),
                    Expanded(child: Qty()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
