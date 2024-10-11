import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'session.dart';
import 'package:serious_python/serious_python.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await SeriousPython.run("app/app.zip", appFileName: "endpoint/endpoint.py");
  } catch (e) {
    print("SeriousPython error: $e");
  }
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SessionPage(),
    );
  }
}
