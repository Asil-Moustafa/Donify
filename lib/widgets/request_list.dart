import 'package:donify/models/request.dart';
import 'package:donify/widgets/request_item.dart';
import 'package:flutter/material.dart';

class RequestList extends StatelessWidget {
  const RequestList({
    super.key,
    required this.requestList,
    required this.onDeleteRequest,
  });
  final List<Request> requestList;
  final void Function(Request) onDeleteRequest;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: requestList.length,
      itemBuilder: (context, index) => Dismissible(
        background: Container(
          padding: EdgeInsets.only(left: 12),
          color: Colors.red,
          alignment: Alignment.centerLeft,
          child: Icon(Icons.delete, color: Colors.white, size: 25),
        ),
        key: ValueKey(requestList[index]),
        child: RequestItem(request: requestList[index]),
        onDismissed: (direction) {
          onDeleteRequest(requestList[index]);
        },
      ),
    );
  }
}
