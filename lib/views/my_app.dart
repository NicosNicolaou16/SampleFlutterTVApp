import 'package:material_ui/material_ui.dart';
import 'package:samplefluttertvapp/views/galaxies_screen/galaxies_screen.dart';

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
      home: const GalaxiesScreen(),
    );
  }
}
