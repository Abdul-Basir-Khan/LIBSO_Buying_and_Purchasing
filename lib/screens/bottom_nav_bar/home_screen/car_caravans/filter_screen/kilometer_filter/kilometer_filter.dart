import 'package:flutter/material.dart';
import 'package:libso/themes/app_colors.dart';
import 'package:libso/themes/app_text_styles.dart';
import 'package:libso/widgets/custom_buttom.dart';

class KilometerFilter extends StatefulWidget {
  const KilometerFilter({super.key});

  @override
  State<KilometerFilter> createState() => _KilometerFilterState();
}

class _KilometerFilterState extends State<KilometerFilter> {
  double _lowerValue = 0;
  double _upperValue = 200000;
  RangeValues _values = const RangeValues(0, 200000);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // Header Section
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 43,
                  height: 4,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF9D9D9D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  BackButton(
                    color: Colors.white.withOpacity(0.20),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    'Kilometer',
                    style: AppTextStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 95),
              // Labels for range limits (0 km and 200,000 km)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Non-editable text fields for the range
                  SizedBox(
                    width: 100,
                    child: TextFormField(
                      controller: TextEditingController(text: '${_values.start.round()} km'),
                      readOnly: true,
                      style: AppTextStyles.boldStyle.copyWith(    color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                width: 0.2,
                                color: Colors.white
                            )
                        ),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                width: 0.2,
                                color: Colors.white
                            )
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 10),
                      ),
                    ),
                  ),
                  SizedBox(width: 20,),

                  SizedBox(width: 20,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                  Text(
                        'Over',
                        style: AppTextStyles.boldStyle.copyWith(
                          color: const Color(0xFF9D9D9D),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(
                        width: 100,
                        child: TextFormField(
                          controller: TextEditingController(text: '${_values.end.round()} km'),
                          readOnly: true,
                          style:  AppTextStyles.boldStyle.copyWith(    color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                width: 0.2,
                                color: Colors.white
                              )
                            ),
                            enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    width: 0.2,
                                    color: Colors.white
                                )
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Custom Slider
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 2,
                  activeTrackColor: AppColors.primaryColor,
                  inactiveTrackColor: AppColors.fontColor,
                  trackShape: const FullWidthTrackShape(),
                  thumbShape:  RectangularThumbShape(), // Rectangular thumb
                  thumbColor: Colors.white,
                  overlayColor: AppColors.primaryColor.withOpacity(0.3),
                  valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
                  valueIndicatorColor: AppColors.primaryColor,
                  valueIndicatorTextStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: RangeSlider(
                  values: _values,
                  min: _lowerValue,
                  max:_upperValue,
                  divisions: 10,
                  labels: RangeLabels(
                    '${_values.start.round()} km',
                    '${_values.end.round()} km',
                  ),
                  onChanged: (r) => setState(() => _values = r),
                ),
              ),

              // Custom Static Labels for specific values
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 4,
                        backgroundColor: Color(0xFF9D9D9D),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        '14,000 km',
                        style: AppTextStyles.boldStyle.copyWith(       color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 4,
                        backgroundColor: Color(0xFF9D9D9D),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        '94,000 km',
                        style: AppTextStyles.boldStyle.copyWith(       color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 4,
                        backgroundColor: Color(0xFF9D9D9D),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        '183,000 km',
                        style: AppTextStyles.boldStyle.copyWith(       color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 90),
        Divider(
          thickness: 0.2,
          color: Colors.white,
          height: 0.2,
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomButton(onTap: () {}, title: "Apply", borderRadius: 7),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// FullWidthTrackShape: Custom track shape
class FullWidthTrackShape extends RoundedRectSliderTrackShape {
  const FullWidthTrackShape();

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = sliderTheme.trackHeight!;
    return Rect.fromLTWH(
      offset.dx,
      offset.dy + (parentBox.size.height - trackHeight) / 2,
      parentBox.size.width,
      trackHeight,
    );
  }
}

// RectangularThumbShape: Custom rectangular thumb shape
class RectangularThumbShape extends SliderComponentShape {
  final double thumbWidth = 24.0;
  final double thumbHeight = 8.0;

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) =>
      Size(thumbWidth, thumbHeight);

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        required bool isDiscrete,
        required TextPainter labelPainter,
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required double value,
        required double textScaleFactor,
        required Size sizeWithOverflow,
      }) {
    final Canvas canvas = context.canvas;

    // Paint the rectangular thumb
    final thumbPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final thumbRect = Rect.fromCenter(center: center, width: thumbWidth, height: thumbHeight);
    canvas.drawRect(thumbRect, thumbPaint);
  }
}
