import 'package:flutter/material.dart';



class DataAnalysisPage extends StatelessWidget {
  final List<ChartData> data = [
    ChartData('يناير', 30),
    ChartData('فبراير', 42),
    ChartData('مارس', 54),
    ChartData('أبريل', 20),
    ChartData('مايو', 76),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تحليل البيانات', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'نظرة عامة على المبيعات',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: data.map((e) => Column(
                
                children: [
                  Text(
                    '\$${e.value}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                  ),
                  Text(
                    e.month,
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              )).toList(),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(color: Colors.black26, blurRadius: 6, spreadRadius: 2),
                  ],
                ),
                padding: EdgeInsets.all(16),
                child: CustomPaint(
                  size: Size(double.infinity, 300),
                  painter: BarChartPainter(data),
                ),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[200],
    );
  }
}

class BarChartPainter extends CustomPainter {
  final List<ChartData> data;
  BarChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final axisPaint = Paint()
      ..color = Colors.black54
      ..strokeWidth = 2;

    double barWidth = size.width / (data.length * 2);
    double maxHeight = size.height - 20;
    int maxValue = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);

    // رسم المحور السفلي
    canvas.drawLine(Offset(0, maxHeight), Offset(size.width, maxHeight), axisPaint);

    for (int i = 0; i < data.length; i++) {
      double barHeight = (data[i].value / maxValue) * maxHeight;
      paint.color = Colors.blueAccent.withOpacity(0.8);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(i * 2 * barWidth + barWidth / 2, maxHeight - barHeight, barWidth, barHeight),
          Radius.circular(6),
        ),
        paint,
      );

      // إضافة تسميات تحت كل شريط
      final textSpan = TextSpan(
        text: data[i].month,
        style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold),
      );
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(i * 2 * barWidth + barWidth / 2 + (barWidth / 2 - textPainter.width / 2), maxHeight + 5),
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class ChartData {
  final String month;
  final int value;

  ChartData(this.month, this.value);
}
