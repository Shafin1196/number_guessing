
import 'package:flutter/material.dart';
import 'package:number_guessing/feature/data/play_model.dart';
import 'package:number_guessing/feature/offline_play/game_start.dart';

class OfflinePlay extends StatefulWidget {
  const OfflinePlay({super.key});

  @override
  State<OfflinePlay> createState() => _OfflinePlayState();
}

class _OfflinePlayState extends State<OfflinePlay> {
   PlayModel _playModel = PlayModel();
  
  void _setPlayer(String player) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title:  Text('Set $player'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration:  InputDecoration(
                  labelText: '$player Name',
                ),
                onChanged: (value) {
                  setState(() {
                    _playModel = player=="Player 1" ? _playModel.copyWith(player1Name: value) : _playModel.copyWith(player2Name: value);
                  });
                },
              ),
              TextField(
                decoration:  InputDecoration(
                  labelText: '$player Selected Number',
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    _playModel = player=="Player 1" ? _playModel.copyWith(player1SelectedNumber: int.tryParse(value)) : _playModel.copyWith(player2SelectedNumber: int.tryParse(value));
                  });
                },
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  _setPlayer("Player 1");
                },
                child: const Text('Set Player 1'),
              ),
              ElevatedButton(
                onPressed: () {
                  _setPlayer("Player 2");
                },
                child: const Text('Set Player 2'),
              ),
              ElevatedButton(
                
                style: ElevatedButton.styleFrom(
                  backgroundColor: _playModel.player1SelectedNumber == -1 || _playModel.player2SelectedNumber == -1
                      ? Theme.of(context).disabledColor
                      : Colors.green,
                ),
                onPressed: () {
                  if(_playModel.player1SelectedNumber == -1 || _playModel.player2SelectedNumber == -1){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please set both players and their selected numbers.')),
                    );
                    return;
                  }

                  //next page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Playing(playModel: _playModel),
                    ),
                  );
                },
                child: const Text('Start Game'),
              ),
             
              
            ],
          ),
        ),
      ),
    );
  }
}