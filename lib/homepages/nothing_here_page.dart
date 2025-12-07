import 'package:flutter/material.dart';

class NothingHerePage extends StatelessWidget {
  const NothingHerePage({super.key, required this.onAddFiles});

  final VoidCallback onAddFiles;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'There\'s nothing here!',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: onAddFiles,
            child: const Text('Add files to the list'),
          ),
        ],
      ),
    );
  }
}
