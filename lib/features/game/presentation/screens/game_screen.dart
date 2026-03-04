import 'package:flutter/material.dart';
import 'package:candy_crush_clone/features/game/presentation/widgets/candy_board_widget.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Candy Crush Clone', style: Theme.of(context).textTheme.titleLarge),
      ),
      body: const Center(
        child: CandyBoardWidget(),
      ),
    );
  }
}
