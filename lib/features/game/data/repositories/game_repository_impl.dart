import 'package:candy_crush_clone/features/game/domain/repositories/game_repository.dart';
import 'package:candy_crush_clone/features/game/domain/entities/candy_board.dart';

class GameRepositoryImpl implements GameRepository {
  @override
  Future<CandyBoard> fetchBoard() async {
    // Simulate network/database operation
    await Future.delayed(const Duration(seconds: 2));
    return CandyBoard(board: List.generate(8, (i) => List.generate(8, (j) => (i + j) % 6)));
  }
}

final gameRepositoryProvider = Provider<GameRepository>((ref) => GameRepositoryImpl());
