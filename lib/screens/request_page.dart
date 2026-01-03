import 'package:donify/db/request_db.dart';
import 'package:donify/models/request.dart';
import 'package:donify/widgets/new_request.dart';
import 'package:donify/widgets/request_list.dart';
import 'package:flutter/material.dart';

class RequestPage extends StatefulWidget {
  const RequestPage({super.key});

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  List<Request> registeredRequests = [];

  Future<void> _loadRequests() async {
    final loadedRequests = await RequestDb().loadRequests();
    setState(() {
      registeredRequests = loadedRequests;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  Future<void> _addRequest(Request request) async {
    await RequestDb().insertRequest(request);
    _loadRequests();
  }

  void _openAddRequestOverlay() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => NewRequest(addNewRequest: _addRequest),
      isScrollControlled: true,
    );
  }

  void _deleteRequest(Request request) {
    if (request.status == Status.pending) {
      final int index = registeredRequests.indexOf(request);
      if (index == -1) return;

      setState(() {
        registeredRequests.removeAt(index);
        RequestDb().deleteRequest(request);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Request deleted'),
          duration: Duration(seconds: 3),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              setState(() {
                registeredRequests.insert(index, request);
                RequestDb().insertRequest(request);
              });
            },
          ),
        ),
      );
      Future.delayed(Duration(seconds: 3), () {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Only pending requests can be deleted')),
      );
    }
    _loadRequests();
  }

  @override
  Widget build(BuildContext context) {
    if (registeredRequests.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Requests"),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              _loadRequests();
              Navigator.pop(context);
            },
          ),
        ),
        body: Center(child: Text('No requests registered yet.')),
        floatingActionButton: FloatingActionButton(
          onPressed: _openAddRequestOverlay,
          backgroundColor: Color.fromARGB(255, 105, 185, 250),
          hoverColor: Color.fromARGB(255, 121, 212, 255),
          elevation: 5,
          child: const Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        backgroundColor: const Color.fromARGB(255, 131, 199, 255),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text("Requests")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: RequestList(
              requestList: registeredRequests,
              onDeleteRequest: _deleteRequest,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddRequestOverlay,
        backgroundColor: Color.fromARGB(255, 105, 185, 250),
        hoverColor: Color.fromARGB(255, 121, 212, 255),
        elevation: 5,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      backgroundColor: const Color.fromARGB(255, 131, 199, 255),
    );
  }
}
