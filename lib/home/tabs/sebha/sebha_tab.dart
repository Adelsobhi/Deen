import 'package:flutter/material.dart';
import 'package:my_islamy/utils/app_styles.dart';
import '../../../utils/app_colors.dart';
import 'package:flutter/src/animation/animation_controller.dart';

class SebhaTab extends StatefulWidget {
  static const String routeName = 'sebha_tab';

  @override
  _SebhaTabState createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab>
    with SingleTickerProviderStateMixin {
  int _counter = 0;
  String _currentZikir = "سبحان الله";
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _incrementCounter() {
    setState(() {
      _counter++;

      // تحريك السبحة بمقدار 1/33 من الدورة في كل ضغطة
      double step = 1 / 33;
      _controller.animateTo(step * (_counter % 33));

      // منطق الأذكار
      if (_counter <= 33) {
        _currentZikir = "سبحان الله";
      } else if (_counter <= 66) {
        _currentZikir = "الحمد لله";
      } else if (_counter <= 99) {
        _currentZikir = "الله أكبر";
      } else if (_counter <= 132) {
        _currentZikir = "لا إله إلا الله";
      } else {
        _counter = 0;
        _currentZikir = "سبحان الله";
        _controller.reset();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.transparent,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/upper_logo.png'),
              Text("اذكر الله ",
                  style: AppStyles.bold20Primary.copyWith(fontSize: 25)),
              SizedBox(height: 20),

              GestureDetector(
                onTap: _incrementCounter,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // 1. الجزء الذي يدور (الصورة فقط)
                    RotationTransition(
                      turns: _controller,
                      child: Image.asset(
                        'assets/images/Sebha_33.png',
                        width: 230, // كبرنا الحجم قليلاً لتناسب النص بالداخل
                      ),
                    ),

                    // 2. الجزء الثابت (النص) - وضعناه خارج الـ RotationTransition
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("$_counter",
                            style: AppStyles.bold30Primary),
                        Text(
                          _currentZikir,
                          style: AppStyles.bold24Primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}