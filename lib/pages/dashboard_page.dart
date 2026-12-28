import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: const Color(0xFF145A35),
        foregroundColor: Colors.white,
      ),

      body: const Center(
        child: SizedBox(),
      ),
    );
  }
}