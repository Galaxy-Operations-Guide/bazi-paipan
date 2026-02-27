import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'core/models/bazi_record.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 初始化 Hive
  await Hive.initFlutter();
  Hive.registerAdapter(BaziRecordAdapter());
  await Hive.openBox<BaziRecord>('bazi_records');
  
  runApp(
    const ProviderScope(
      child: BaziPaipanApp(),
    ),
  );
}
