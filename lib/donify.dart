import 'package:donify/db/donation_db.dart';
import 'package:donify/db/request_db.dart';
import 'package:donify/models/donation.dart';
import 'package:donify/models/request.dart';
import 'package:donify/screens/chart_page.dart';
import 'package:donify/screens/done_request.dart';
import 'package:donify/screens/home_page.dart';
import 'package:donify/screens/remaining_request.dart';
import 'package:donify/widgets/donify_drawer.dart';
import 'package:flutter/material.dart';

class Donify extends StatefulWidget {
  const Donify({super.key, required this.isDarkMode, this.onThemeChanged});
  final bool isDarkMode;
  final void Function(bool)? onThemeChanged;

  @override
  State<Donify> createState() => _DonifyState();
}

class _DonifyState extends State<Donify> {
  int _selectedIndex = 0;
  final RequestDb _requestDb = RequestDb();
  final DonationDb _donationDb = DonationDb();

  List<Request> done = [];
  List<Request> remaining = [];
  List<Request> allRequests = [];
  List<Donation> allDonations = [];

  Future<void> loadData() async {
    final requests = await _requestDb.loadRequests();
    final donations = await _donationDb.loadDonations();

    final List<Request> doneList = [];
    final List<Request> remainingList = [];
    //final List<Donation> donationCopy = List.from(donations);

    for (final request in requests) {
      final matchIndex = donations.indexWhere(
        (donation) =>
            donation.status == DonationStatus.pending &&
            donation.category == request.category &&
            donation.location == request.location,
      );

      if (matchIndex != -1) {
        // final matchedDonation = donations[matchIndex];
        final updatedRequest = Request(
          id: request.id,
          name: request.name,
          phoneNumber: request.phoneNumber,
          category: request.category,
          location: request.location,
          date: request.date,
          status: Status.done,
        );

        await _requestDb.updateRequest(updatedRequest);
        for (final request in requests) {
          final matchIndex = donations.indexWhere(
            (donation) =>
                donation.status == DonationStatus.pending &&
                donation.category == request.category &&
                donation.location == request.location,
          );

          if (matchIndex != -1) {
            final matchedDonation = donations[matchIndex];
            final updatedDonation = Donation(
              id: matchedDonation.id,
              title: matchedDonation.title,
              date: matchedDonation.date,
              info: matchedDonation.info,
              category: matchedDonation.category,
              location: matchedDonation.location,
              status: DonationStatus.used,
            );
            await _donationDb.updateDonation(updatedDonation);
            donations[matchIndex] = updatedDonation;

            final updatedRequest = Request(
              id: request.id,
              name: request.name,
              phoneNumber: request.phoneNumber,
              category: request.category,
              location: request.location,
              date: request.date,
              status: Status.done,
            );
            await _requestDb.updateRequest(updatedRequest);

            doneList.add(updatedRequest);
          } else {
            remainingList.add(request);
          }
        }

        doneList.add(request);
        //donations.removeAt(matchIndex);
        // _donationDb.deleteDonation(matchedDonation);
      } else {
        remainingList.add(request);
      }
    }

    setState(() {
      done = doneList;
      remaining = remainingList;
      allRequests = requests;
      allDonations = donations;
    });
  }

  Future<void> _onItemTapped(int index) async {
    if (index == 3) {
      await loadData(); // refresh data from DB first
    }
    setState(() => _selectedIndex = index);
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(),
      DoneRequest(doneRequestList: done),
      RemainingRequest(),
      ChartPage(donations: allDonations, requests: allRequests),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Donify',
          style: TextStyle(fontSize: 15, color: Color.fromARGB(255, 1, 41, 59)),
        ),
        automaticallyImplyLeading: true,
        toolbarHeight: 40,
        backgroundColor: Colors.blue.shade50,
      ),
      drawer: DonifyDrawer(
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
      backgroundColor: Colors.blue.shade200,
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.check),
            label: 'MatchedRequests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timelapse_rounded),
            label: 'UnMatchedRequests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_chart_rounded),
            label: 'Chart',
          ),
        ],
        onTap: _onItemTapped,
        currentIndex: _selectedIndex,
        selectedItemColor: const Color.fromARGB(255, 5, 110, 158),
        unselectedItemColor: const Color.fromARGB(153, 119, 195, 245),
        //backgroundColor: Color.fromARGB(255, 29, 82, 116),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade200,
              Colors.blue.shade50,
              Colors.blue.shade100,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: pages[_selectedIndex],
      ),
    );
  }
}
