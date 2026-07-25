import 'package:flutter/material.dart';

class PaymentMethodItem extends StatelessWidget {
  const PaymentMethodItem({super.key, this.isActive = false, required this.image,});

  final bool isActive;
  final String image;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 100,
      height: 62,
      decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: isActive ? const Color(0xff34A853): const Color(0xff000000)),
              borderRadius: BorderRadius.circular(15)
          ),
          shadows: [
            BoxShadow(
                color: isActive ? const Color(0xff34A853): const Color(0xff000000),
                blurRadius: 4,
                offset: const Offset(0, 0),
                spreadRadius: 0
            ),
          ]
      ),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15)
        ),
        child: Image.asset(image,fit: BoxFit.scaleDown,),
      ),
    );
  }
}
