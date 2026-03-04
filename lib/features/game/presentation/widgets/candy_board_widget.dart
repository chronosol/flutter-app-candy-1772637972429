import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:candy_crush_clone/features/game/presentation/controllers/game_controller.dart';

class CandyBoardWidget extends ConsumerWidget {
  const CandyBoardWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<CandyBoard> boardState = ref.watch(gameControllerProvider);

    return boardState.when(
      data: (board) => GridView.builder(
        itemCount: board.board.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 8),
        itemBuilder: (context, index) {
          final int row = index ~/ board.board.length;
          final int col = index % board.board.length;

          return Container(
            margin: const EdgeInsets.all(2.0),
            color: Colors.orangeAccent,
            child: Center(child: Text(board.board[row][col].toString())),
          );
        },
      ),
      loading: () => const CircularProgressIndicator(),
      error: (e, stack) => Text('Error: $e'),
    );
  }
}
