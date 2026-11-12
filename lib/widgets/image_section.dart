import 'package:flutter/material.dart';

class ImageSection extends StatelessWidget {
  final bool landscape;
  const ImageSection({super.key, this.landscape = false});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset('assets/images/rajang_river.jpg', fit: BoxFit.cover),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withOpacity(0.65)],
            ),
          ),
        ),
        const Positioned(
          left: 18,
          right: 18,
          bottom: 18,
          child: Text(
            'Rajang River Horizon  •  Sibu, Sarawak',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),
      ],
    );
  }
}
