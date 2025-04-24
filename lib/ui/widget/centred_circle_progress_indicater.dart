import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CentredCircleProgressIndicater extends StatelessWidget {
  const CentredCircleProgressIndicater({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(),);
  }
}
