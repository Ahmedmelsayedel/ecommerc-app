import 'package:flutter/material.dart';






class DataAnalysisPageprice extends StatelessWidget {
 

  final Map<String, double> mostPurchasedPrices = {
    'Product A': 150.0,
    'Product B': 100.0,
    'Product C': 200.0,
    'Product D': 80.0,
  };

 final String selectedCategory = 'all';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تحليل المبيعات')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
         
            
        
            SizedBox(height: 20),
            Text("متوسط الاسعار الاكثر شراء", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Column(children: _buildBarChart(_filterData(mostPurchasedPrices), Colors.red)),
          ],
        ),
      ),
    );
  }

  Map<String, double> _filterData(Map<String, num> data) {
    if (selectedCategory == 'all') {
      return data.map((k, v) => MapEntry(k, v.toDouble()));
    }
    return {
      selectedCategory: data[selectedCategory]?.toDouble() ?? 0.0,
    };
  }

  List<Widget> _buildBarChart(Map<String, double> data, Color color) {
    if (data.isEmpty) return [Text('لا توجد بيانات')];
    double maxValue = data.values.reduce((a, b) => a > b ? a : b);
    return data.entries.map((entry) {
      double barWidth = (entry.value / maxValue) * 200;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0),
        child: Row(
          children: [
            SizedBox(width: 80, child: Text(entry.key)),
            Container(
              height: 20,
              width: barWidth,
              color: color,
            ),
            SizedBox(width: 10),
            Text(entry.value.toString()),
          ],
        ),
      );
    }).toList();
  }
}

