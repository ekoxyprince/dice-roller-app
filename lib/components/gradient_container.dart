import "package:flutter/material.dart";
import "package:myapp/components/dice_roller.dart";
//import "package:myapp/components/styled_text.dart";

//Alignment?
var startAlignment = Alignment.topLeft;
final stopAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  //const GradientContainer({super.key,required this.colors});  you can used named argument adding required this.colors
  const GradientContainer(this.colors, {super.key});
  //create new constructor GradientContainer.func({super.key}):color = color
  final List<Color> colors;
  @override
  Widget build(BuildContext ctx) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: startAlignment,
          end: stopAlignment,
        ),
      ),
      child: Center(
        child: DiceRoller()
      ),
    );
  }
}
