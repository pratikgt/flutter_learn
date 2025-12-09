import 'package:batch_35c_flutter/screens/arithematicbutton_screen.dart';
import 'package:batch_35c_flutter/screens/arthematic_screen.dart';
import 'package:batch_35c_flutter/screens/column_screen.dart';
import 'package:batch_35c_flutter/screens/container_screen.dart';
import 'package:batch_35c_flutter/screens/flexible_expanded_screen.dart';
import 'package:batch_35c_flutter/screens/imageview_screen.dart';

import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FlexibleExpandedScreen());
  }
}
