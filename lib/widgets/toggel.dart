import 'package:flutter/material.dart';

class Toggel extends StatefulWidget {
  const Toggel({super.key});

  @override
  State<Toggel> createState() => _ToggelState();
}

class _ToggelState extends State<Toggel> {
  bool isiced = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          _buildanimationToggel("Hot", !isiced),
          _buildanimationToggel("Iced", isiced),
        ],
      ),
    );
  }

  Widget _buildanimationToggel(lable, bool selected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isiced = lable == "Iced";
        });
      },
      child: AnimatedContainer(
        curve: Curves.easeIn,
        padding: EdgeInsets.symmetric(horizontal: 20),
        alignment: Alignment.bottomCenter,
        duration: Duration(milliseconds: 400),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: selected ? Colors.white : Colors.grey,
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Text(lable, style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
