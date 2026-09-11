import 'package:flutter/material.dart';
import '../../../../../Core/utilis/styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, this.onTap, required this.text,
    this.isLoading= false});

  final String text;
  final void Function()? onTap;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 64,
        decoration: ShapeDecoration(
            color: const Color(0xff34A853),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)
            )
        ),
        child: Center(child:
        isLoading ? const Center(child: CircularProgressIndicator(),) :
        Text(text,style: Styles.style22,)),
      ),
    );
  }
}
