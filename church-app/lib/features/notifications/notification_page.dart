import 'package:church_app/core/widgets/navigations/app_topbar.dart';
import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopbar(title: "Notifications"),
      body: Container(
        alignment: Alignment.center,
        child: Text("Notifications"),
      ),
    );
  }
}