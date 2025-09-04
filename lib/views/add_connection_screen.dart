import 'package:flutter/material.dart';

import '../widgets/custom_appBar.dart';

class AddConnectionScreen extends StatefulWidget {
  const AddConnectionScreen({super.key});

  @override
  State<AddConnectionScreen> createState() => _AddConnectionScreenState();
}

class _AddConnectionScreenState extends State<AddConnectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Add Connection",
        showBack: true,
        onBack: () => Navigator.pop(context),
      ),
      body: Center(child: Text("AddConnectionScreen"),),);
  }
}
