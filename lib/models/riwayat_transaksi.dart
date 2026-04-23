import 'package:flutter/material.dart';

class TransactionHistory {
  String name;
  String kategori;
  String jumlah;
  IconData icon;
  Color color;

  TransactionHistory({
    required this.name,
    required this.kategori,
    required this.jumlah,
    required this.icon,
    required this.color,
  });
}

var historyList = [
  TransactionHistory(
    name: 'Netflix',
    kategori: 'Hiburan',
    jumlah: '-Rp 149.000',
    icon: Icons.movie,
    color: Colors.red,
  ),
  TransactionHistory(
    name: 'Gaji Bulanan',
    kategori: 'Pendapatan Utama',
    jumlah: '+Rp 5.000.000',
    icon: Icons.attach_money,
    color: Colors.green,
  ),
  TransactionHistory(
    name: 'Galon Le Minerale',
    kategori: 'Makan Minum',
    jumlah: '-Rp 21.000',
    icon: Icons.restaurant,
    color: Colors.orange,
  ),
  TransactionHistory(
    name: 'Ayam Malay',
    kategori: 'Makan Minum',
    jumlah: '-Rp 12.000',
    icon: Icons.restaurant,
    color: Colors.orange,
  ),
  TransactionHistory(
    name: 'Youtube Premium',
    kategori: 'Hiburan',
    jumlah: '-Rp 50.000',
    icon: Icons.restaurant,
    color: Colors.red,
  ),
];
