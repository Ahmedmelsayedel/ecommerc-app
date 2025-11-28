import 'package:flutter/material.dart';


class SalesRevenueAnalysisPage extends StatelessWidget {
  final List<Sale> sales = [
    Sale('منتج 1', 50, 5),
    Sale('منتج 2', 30, 3),
    Sale('منتج 3', 70, 7),
  ];

  int getTotalRevenue() {
    return sales.fold(0, (sum, sale) => sum + (sale.price * sale.quantity));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تحليل إيرادات المبيعات', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إجمالي الإيرادات: \$${getTotalRevenue()}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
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
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('المنتج', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('السعر', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('الكمية', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('الإيرادات', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                  rows: sales
                      .map((sale) => DataRow(cells: [
                            DataCell(Text(sale.product)),
                            DataCell(Text('\$${sale.price.toString()}')),
                            DataCell(Text(sale.quantity.toString())),
                            DataCell(Text('\$${(sale.price * sale.quantity).toString()}')),
                          ]))
                      .toList(),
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

class Sale {
  final String product;
  final int price;
  final int quantity;

  Sale(this.product, this.price, this.quantity);
}
