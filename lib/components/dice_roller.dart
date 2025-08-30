import 'package:flutter/material.dart';
import 'dart:math';

final randomizer = Random();
class DiceRoller extends StatefulWidget{
  const DiceRoller({super.key});
  @override
  State<StatefulWidget> createState(){
    return _DiceRollerState();
  }
}
class _DiceRollerState extends State<DiceRoller> {
  var currentDiceNum = 2;
  void rollDice() {
    setState(() {
    currentDiceNum = randomizer.nextInt(6)+1;
    });
  }
  @override
  Widget build(ctx){
    return  Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset("assets/images/dice-$currentDiceNum.png", width: 200),
            SizedBox(height: 20,),
            TextButton(
              onPressed: rollDice,
              style: TextButton.styleFrom(
                //padding: EdgeInsets.all(20),
                foregroundColor: Colors.white
              ),
              child: Text("Roll Dice",
              style: TextStyle(
                fontSize: 28
              ),),
            ),
          ],
        );
  }
}