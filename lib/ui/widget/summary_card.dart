import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key, required this.title, required this.count,
  });
  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 16),
        child: Column(
          children: [
            Text('${count}',style: Theme.of(context).textTheme.titleLarge,),
            Text(title,style: Theme.of(context).textTheme.bodyMedium,)
          ],
        ),
      ),
    );
  }
}