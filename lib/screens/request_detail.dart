import 'package:donify/models/request.dart';
import 'package:donify/widgets/detail_style.dart';
import 'package:flutter/material.dart';

class RequestDetail extends StatelessWidget {
  const RequestDetail({super.key, required this.request});
  final Request request;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Request Details")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetailStyle(icon: Icons.person, label: "Name", value: request.name),
            Divider(),
            DetailStyle(
              icon: Icons.calendar_today,
              label: "Date",
              value: request.formattedDate,
            ),
            Divider(),
            DetailStyle(
              icon: Icons.phone,
              label: "Phone",
              value: request.phoneNumber.toString(),
            ),
            Divider(),
            DetailStyle(
              icon: Icons.location_on,
              label: "Location",
              value: request.location.name,
            ),
            Divider(),
            DetailStyle(
              icon: Icons.category,
              label: "Category",
              value: request.category.name,
            ),
            Divider(),
            DetailStyle(
              icon: Icons.info,
              label: "Status",
              value: request.status.name,
            ),
          ],
        ),
      ),
    );
  }
}
