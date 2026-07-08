import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:number_guessing/feature/data/play_model.dart';
import 'package:number_guessing/feature/offline_play/play_screen.dart';

class Playing extends StatefulWidget {
  const Playing({super.key,required this.playModel});
  final PlayModel playModel;
  @override
  State<Playing> createState() => _PlayingState();
}

class _PlayingState extends State<Playing> {
   PlayModel _playModel=PlayModel();
  @override
  initState() {
    _playModel=widget.playModel;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:  Text("${_playModel.isPlayer1Turn ? _playModel.player1Name : _playModel.player2Name}'s Turn"),
      ),
      body:  Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 10,
                  crossAxisSpacing: 4.0,
                  mainAxisSpacing: 4.0,
                ),
                itemCount: _playModel.isPlayer1Turn ? _playModel.player1remainedNumbers.length : _playModel.player2remainedNumbers.length,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      int selectedNumber=_playModel.isPlayer1Turn ? _playModel.player1remainedNumbers[index] : _playModel.player2remainedNumbers[index];
                      log("Selected Number: $selectedNumber");
                      
                      if(_playModel.isPlayer1Turn){
                        if(selectedNumber==_playModel.player2SelectedNumber){
                          log("${_playModel.player1Name} Wins");
                          setState(() {
                             _playModel=_playModel.copyWith(isGameOver: true);
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${_playModel.player1Name} Wins!  ${_playModel.player2Name} selected number was ${_playModel.player2SelectedNumber}")),
                          );
                          Future.delayed(Duration(seconds: 2), () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (context) => OfflinePlay()),
                            );
                          });
                         
                        }
                        else{
                          log("Player 1 Turn: ${_playModel.isPlayer1Turn}");
                          final List<int> updatedRemainedNumber=[];
                          if(selectedNumber > _playModel.player2SelectedNumber){
                            for(int i=_playModel.player1remainedNumbers[0];i<selectedNumber;i++){
                              updatedRemainedNumber.add(i);
                            }
                          }
                          else{
                            for(int i=selectedNumber+1;i<=_playModel.player1remainedNumbers.last;i++){
                              updatedRemainedNumber.add(i);
                            }
                          }
                          setState(() {
                            _playModel=_playModel.copyWith(
                              isPlayer1Turn: false,
                              player1remainedNumbers: updatedRemainedNumber ,
                            );
          
                          });
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${_playModel.player2Name}'s Turn")),
                          );
                        }
                      }
                      else{
                        if(selectedNumber==_playModel.player1SelectedNumber){
                          log("${_playModel.player2Name} Wins");
                          setState(() {
                            _playModel=_playModel.copyWith(isGameOver: true);
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${_playModel.player2Name} Wins! ${_playModel.player1Name} selected number was ${_playModel.player1SelectedNumber}")),
                          );
                          Future.delayed(Duration(seconds: 2), () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (context) => OfflinePlay()),
                            );
                          });
                        }else{
                          setState(() {
                             final List<int> updatedRemainedNumber=[];
                          if(selectedNumber > _playModel.player1SelectedNumber){
                            for(int i=_playModel.player2remainedNumbers[0];i<selectedNumber;i++){
                              updatedRemainedNumber.add(i);
                            }
                          }
                          else{
                            for(int i=selectedNumber+1;i<=_playModel.player2remainedNumbers.last;i++){
                              updatedRemainedNumber.add(i);
                            }
                          }
                             _playModel=_playModel.copyWith(
                              isPlayer1Turn: true,
                              player2remainedNumbers: updatedRemainedNumber,
                            );
                          });
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${_playModel.player1Name}'s Turn")),
                          );
                        }
                      }
          
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.grey[600],
                      child: Center(
                        child: Text('${_playModel.isPlayer1Turn ? _playModel.player1remainedNumbers[index] : _playModel.player2remainedNumbers[index]}',
                        style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}