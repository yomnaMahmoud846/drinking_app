import 'package:burger/screan/drinks/drinkdetils.dart';
import 'package:flutter/material.dart';

class Drinks extends StatelessWidget {
  final String image;
  final String name;
  final String title;
  const Drinks({
    super.key,
    required this.image,
    required this.name,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 45),

          ///****card***///
          child: Card(
            color: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 75, horizontal: 8),
              child: Row(),
            ),
          ),
        ),

        // Positioned(
        //   bottom: 0,
        //   top: 200,
        //   left: 20,
        //   child: Stack(
        //     children: [
        //       Container(
        //         width: 30,
        //         height: 10,
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(20),
        //           boxShadow: [
        //             BoxShadow(
        //               color: Colors.grey.shade800,
        //               blurRadius: 30,
        //               spreadRadius: 2,
        //             ),
        //           ],
        //         ),
        //       ),
        //     ],
        //   ),
        // ),

        ///****images***///
        Positioned(
          top: -9,
          left: 16,
          bottom: 70,
          child: Image.asset(image, fit: BoxFit.contain),
        ),

        ///****Text***///
        Positioned(
          top: 100,
          right: 70,
          bottom: 0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.normal,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),

        ///****button***///
        Positioned(
          top: 85,
          bottom: 0,
          right: 50,
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => Drinkdetils()),
            ),
            child: Container(
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black45),
              ),
              child: Icon(Icons.arrow_forward, color: Colors.black54, size: 19),
            ),
          ),
        ),
      ],
    );
  }
}
