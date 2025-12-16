import 'package:burger/widgets/drinks.dart';
import 'package:burger/widgets/model.dart';
import 'package:flutter/material.dart';

class Bodyhome extends StatefulWidget {
  const Bodyhome({super.key});

  @override
  State<Bodyhome> createState() => _BodyhomeState();
}

class _BodyhomeState extends State<Bodyhome> {
  ScrollController controller = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            controller: controller,
            itemCount: DrinkModel.drinks.length,
            itemBuilder: (context, index) {
              final drink = DrinkModel.drinks[index];
              return AnimatedBuilder(
                animation: controller,
                builder: (context, child) {
                  double offest = 0;
                  if (controller.hasClients) {
                    offest = controller.offset / 100 - index;
                  }
                  offest = offest.clamp(0, 1);
                  return Transform.scale(
                    scale: 1 - (offest * 0.1),
                    child: Drinks(
                      image: drink.image,
                      name: drink.name,
                      title: drink.title,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
