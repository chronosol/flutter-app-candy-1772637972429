import 'package:candy_crush_clone/features/game/domain/entities/candy_board.dart';

abstract class GameRepository {
  Future<CandyBoard> fetchBoard();
}
