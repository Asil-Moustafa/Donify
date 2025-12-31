import 'package:donify/db/request_db.dart';
import 'package:donify/models/request.dart';
import 'package:donify/widgets/request_item.dart';
import 'package:flutter/material.dart';

class DoneRequest extends StatefulWidget {
  const DoneRequest({super.key, required this.doneRequestList});
  final List<Request> doneRequestList;

  @override
  State<DoneRequest> createState() => _DoneRequestState();
}

class _DoneRequestState extends State<DoneRequest> {
  final RequestDb _requestDb = RequestDb();
  List<Request> _done = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadDone();
  }

  Future<void> _loadDone() async {
    final all = await _requestDb.loadRequests();
    setState(() {
      _done = all.where((r) => r.status == Status.done).toList();
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return Center(child: CircularProgressIndicator());
    if (_done.isEmpty) return Center(child: Text('No done requests'));
    return RefreshIndicator(
      onRefresh: _loadDone,
      child: ListView.builder(
        itemCount: _done.length,
        itemBuilder: (context, index) => RequestItem(request: _done[index]),
      ),
    );
  }
}
