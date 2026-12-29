import 'package:material_ui/material_ui.dart';
import 'package:samplefluttertvapp/views/ships_screen/ships_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ShipsScreen(),
    );
  }
}
