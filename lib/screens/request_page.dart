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
  List<Request> registeredRequests = [
    /*Request(
      id: Uuid().v4(),
      name: 'lara',
      location: Location.baalbek,
      date: DateTime.now(),
      phoneNumber: 03112434,
      category: Category.money,
    ),
    Request(
      id: Uuid().v4(),
      name: 'nour',
      location: Location.south,
      date: DateTime.now(),
      phoneNumber: 03112434,
      category: Category.money,
    ),*/
  ];
  Future<void> _loadRequests() async {
    final loadedRequests = await RequestDb().loadRequests();
    setState(() {
      registeredRequests = loadedRequests;
    });
  }

  Future<void> _addRequest(Request request) async {
    await RequestDb().insertRequest(request);
    _loadRequests();
  }

  Future<void> _deleteRequest(Request request) async {
    RequestDb().deleteRequest(request);
    _loadRequests();
  }

  void _openAddRequestOverlay() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => NewRequest(addNewRequest: _addRequest),
      isScrollControlled: true,
    );
  }

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  /* void _addNewRequest(Request request) async {
    setState(() {
      registeredRequests.add(request);
    });
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Requests")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: RequestList(
              requestList: registeredRequests,
              onDeleteRequest: (request) {
                final int index = registeredRequests.indexOf(request);
                if (index == -1) return;

                // remove from UI and DB immediately
                registeredRequests.removeAt(index);
                setState(() {});
                RequestDb().deleteRequest(request);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Request deleted'),
                    action: SnackBarAction(
                      label: 'Undo',
                      onPressed: () async {
                        await RequestDb().insertRequest(request);
                        setState(
                          () => registeredRequests.insert(index, request),
                        );
                      },
                    ),
                    duration: Duration(seconds: 3),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddRequestOverlay,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
