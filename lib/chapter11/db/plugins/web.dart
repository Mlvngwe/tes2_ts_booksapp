import 'package:drift/drift.dart';
// ignore: deprecated_member_use
import 'package:drift/web.dart'; 

QueryExecutor openConnection() {
  // Kita pakai cara lama, tapi kita "bungkam" error-nya dengan 'ignore'
  // supaya aplikasi bisa jalan dan kamu bisa fokus ke logika database
  // ignore: deprecated_member_use
  return WebDatabase('db');
}