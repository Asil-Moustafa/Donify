import 'package:donify/db/request_db.dart';
import 'package:donify/models/request.dart';
import 'package:donify/widgets/request_item.dart';
import 'package:flutter/material.dart';

class RemainingRequest extends StatefulWidget {
  const RemainingRequest({super.key});

  @override
  State<RemainingRequest> createState() => _RemainingRequestState();
}

class _RemainingRequestState extends State<RemainingRequest> {
  final RequestDb _requestDb = RequestDb();
  List<Request> _remaining = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadRemaining();
  }

  Future<void> _loadRemaining() async {
    final all = await _requestDb.loadRequests();
    setState(() {
      _remaining = all.where((r) => r.status == Status.pending).toList();
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return Center(child: CircularProgressIndicator());
    if (_remaining.isEmpty) return Center(child: Text('No remaining requests'));
    return RefreshIndicator(
      onRefresh: _loadRemaining,
      child: ListView.builder(
        itemCount: _remaining.length,
        itemBuilder: (context, index) =>
            RequestItem(request: _remaining[index]),
      ),
    );
  }
}
