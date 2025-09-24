import 'package:flutter/material.dart';
import 'package:yandex_maps_mapkit/init.dart' as init;
import 'package:yandex_maps_mapkit/yandex_map.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init.initMapkit(apiKey: 'ef3e5f66-b465-48b2-a2a9-ef5892233b68');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', home: const MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height * 0.8;
    final width = size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SizedBox(
          height: height,
          width: width,

          child: YandexMap(onMapCreated: (mapWindow) async {}),
        ),
      ),
    );
  }
}
