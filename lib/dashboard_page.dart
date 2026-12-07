import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Click the greater number to win.")),
      body: Column(
        children: [
          Row(
            children: [
              
            ],
          )
        ],
      ),
    );
  }
}
