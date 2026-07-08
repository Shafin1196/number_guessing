class PlayModel {
  final String id;
  final String player1Name;
  final String player2Name;
  final int player1SelectedNumber;
  final int player2SelectedNumber;
  final List<int> player1remainedNumbers;
  final List<int> player2remainedNumbers;
  final bool isPlayer1Turn;
  final bool isGameOver;

  PlayModel({
    String? id,
    this.player1Name = 'Player 1',
    this.player2Name = 'Player 2',
    this.player1SelectedNumber = -1,
    this.player2SelectedNumber = -1,
    List<int>? player1remainedNumbers,
    List<int>? player2remainedNumbers,
    bool? isPlayer1Turn,
    bool? isGameOver,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        player1remainedNumbers = player1remainedNumbers ?? List.generate(100, (i) => i + 1),
        player2remainedNumbers = player2remainedNumbers ?? List.generate(100, (i) => i + 1),
        isPlayer1Turn = isPlayer1Turn ?? true,
        isGameOver = isGameOver ?? false;

  PlayModel copyWith({
    String? player1Name,
    String? player2Name,
    List<int>? player1remainedNumbers,
    List<int>? player2remainedNumbers,
    int? player1SelectedNumber,
    int? player2SelectedNumber,
    bool? isPlayer1Turn,
    bool? isGameOver,
  }) {
    return PlayModel(
      id: id,
      player1Name: player1Name ?? this.player1Name,
      player2Name: player2Name ?? this.player2Name,
      player1SelectedNumber: player1SelectedNumber ?? this.player1SelectedNumber,
      player2SelectedNumber: player2SelectedNumber ?? this.player2SelectedNumber,
      player1remainedNumbers: player1remainedNumbers ?? this.player1remainedNumbers,
      player2remainedNumbers: player2remainedNumbers ?? this.player2remainedNumbers,
      isPlayer1Turn: isPlayer1Turn ?? this.isPlayer1Turn,
      isGameOver: isGameOver ?? this.isGameOver,
    );
  }
}