import 'package:donify/db/donation_db.dart';
import 'package:donify/models/donation.dart';
import 'package:donify/widgets/donation_list.dart';
import 'package:donify/widgets/new_donation.dart';
import 'package:flutter/material.dart';

class DonationPage extends StatefulWidget {
  const DonationPage({super.key});

  @override
  State<DonationPage> createState() => _DonationPageState();
}

class _DonationPageState extends State<DonationPage> {
  List<Donation> registeredDonations = [];

  Future<void> _loadDonations() async {
    final loadedDonations = await DonationDb().loadDonations();
    setState(() {
      registeredDonations = loadedDonations;
    });
  }

  Future<void> _addDonation(Donation donation) async {
    await DonationDb().insertDonation(donation);
    _loadDonations();
  }

  void _deleteDonation(Donation donation) {
    if (donation.status == DonationStatus.pending) {
      final int index = registeredDonations.indexOf(donation);
      setState(() {
        registeredDonations.removeAt(index);
        DonationDb().deleteDonation(donation);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Donation deleted'),
          duration: Duration(seconds: 3),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              setState(() {
                registeredDonations.insert(index, donation);
                DonationDb().insertDonation(donation);
              });
            },
          ),
        ),
      );
      Future.delayed(Duration(seconds: 2), () {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Only pending donations can be deleted')),
      );
    }

    _loadDonations();
  }

  void _openAddDonationOverlay() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => NewDonation(addNewDonation: _addDonation),
      isScrollControlled: true,
    );
  }

  @override
  void initState() {
    super.initState();
    _loadDonations();
  }

  @override
  Widget build(BuildContext context) {
    if (registeredDonations.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text("Donations")),
        body: Center(child: Text('No donations registered yet.')),
        floatingActionButton: FloatingActionButton(
          onPressed: _openAddDonationOverlay,
          backgroundColor: Color.fromARGB(255, 105, 185, 250),
          hoverColor: Color.fromARGB(255, 121, 212, 255),
          elevation: 5,
          child: Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        backgroundColor: Color.fromARGB(255, 131, 199, 255),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text("Donations")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: DonationList(
              donationList: registeredDonations,
              onDeleteDonation: _deleteDonation,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddDonationOverlay,
        backgroundColor: Color.fromARGB(255, 105, 185, 250),
        hoverColor: Color.fromARGB(255, 121, 212, 255),
        elevation: 5,
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      backgroundColor: Color.fromARGB(255, 109, 183, 243),
    );
  }
}
