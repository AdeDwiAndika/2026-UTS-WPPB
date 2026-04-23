import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:uts/widget/app_bar.dart';
import 'package:uts/models/riwayat_transaksi.dart';
import 'package:uts/widget/floating_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // SALDO
            Padding(
              padding: const EdgeInsets.only(top: 8.0, right: 28.0, left: 28.0),
              child: Container(
                height: 190,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // TEXT UTAMA
                    Text(
                      'Total Saldo anda',
                      style: TextStyle(fontSize: 16, color: Colors.white60),
                    ),
                    // SALDO
                    SizedBox(height: 8),
                    Text(
                      'Rp 1.000.000',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // PEMASUKAN
                        Container(
                          margin: EdgeInsets.only(top: 16.0, right: 8.0),
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.0,
                            vertical: 8.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.arrow_downward, color: Colors.green),
                              SizedBox(width: 4),
                              Column(
                                children: [
                                  Text(
                                    'Pemasukan',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Rp 500.000',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // PENGELUARAN
                        Container(
                          margin: EdgeInsets.only(top: 16.0),
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.0,
                            vertical: 8.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.arrow_upward, color: Colors.red),
                              SizedBox(width: 4),
                              Column(
                                children: [
                                  Text(
                                    'Pengeluaran',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Rp 500.000',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                  // PEMASUKAN & PENGELUARAN
                ),
              ),
            ),

            // ICON BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 28.0,
                vertical: 32.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(50, 68, 137, 255),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.wallet, color: Colors.blueAccent),
                      ),
                      SizedBox(height: 8),
                      Text("Dompet"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(30, 104, 58, 183),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.document_scanner,
                          color: Colors.deepPurple,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text("Laporan"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(70, 253, 198, 87),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.shopping_bag,
                          color: Colors.amber[400],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text("Tagihan"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(65, 189, 233, 255),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.grid_view_rounded,
                          color: const Color.fromARGB(100, 38, 118, 159),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text("Lainnya"),
                    ],
                  ),
                ],
              ),
            ),

            // RIWAYAT TRANSAKSI
            Padding(
              padding: const EdgeInsets.symmetric( horizontal: 28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Riwayat Transaksi',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(Icons.more_horiz, color: Colors.grey),
                    ],
                  ),

                  SizedBox(height: 16),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: historyList.length,
                    itemBuilder: (context, index) {
                      final item = historyList[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white54,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: item.color.withOpacity(0.1),
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(item.icon, color: item.color),
                          ),
                          title: Text(item.name),
                          subtitle: Text(
                            item.kategori,
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          trailing: Text(
                            item.jumlah,
                            style: TextStyle(
                              color: item.color,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: MyFloatingButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
