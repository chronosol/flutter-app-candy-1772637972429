import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:candy_crush_clone/features/game/domain/entities/candy_board.dart';
import 'package:candy_crush_clone/features/game/domain/repositories/game_repository.dart';

class GameController extends AsyncNotifier<CandyBoard> {
  @override
  Future<CandyBoard> build() async {
    return await ref.read(gameRepositoryProvider).fetchBoard();
  }
}

final gameControllerProvider = AsyncNotifierProvider<GameController, CandyBoard>(GameController.new);
