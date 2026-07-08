import 'package:flutter/material.dart';
import 'package:number_guessing/feature/offline_play/play_screen.dart';

class Home extends StatelessWidget {
  const Home({super.key});
  static const String routeName = '/home';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Mode',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),),
        centerTitle: true,
        
      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(

                  const SnackBar(
                    duration: Duration(seconds: 1),
                    content: Text('Service is not available yet. Please try again later.')),
                );
              },
              child: const Text('Online Play'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push( 
                  MaterialPageRoute(builder: (context) => const OfflinePlay()),
                );
              },
              child: const Text('Offline Play'),
            ),
          ],
        ),
      ),
    );
  }
}