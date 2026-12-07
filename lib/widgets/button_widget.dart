import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
    this.fontSize = 16,
    this.width,
    this.height,
  });

  final String text;
  final VoidCallback? onPressed;
  final double fontSize;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 192, 145, 5),
          foregroundColor: Colors.white,
          elevation: 2,
          textStyle: TextStyle(fontSize: fontSize, fontWeight: .bold),
          shape: RoundedRectangleBorder(borderRadius: .circular(15)),
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
