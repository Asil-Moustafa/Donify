import 'package:donify/db/donation_db.dart';
import 'package:donify/models/donation.dart';
//import 'package:donify/services/delete.dart';
import 'package:donify/widgets/donation_list.dart';
import 'package:donify/widgets/new_donation.dart';
import 'package:flutter/material.dart';
//import 'package:uuid/uuid.dart';

class DonationPage extends StatefulWidget {
  const DonationPage({super.key});

  @override
  State<DonationPage> createState() => _DonationPageState();
}

class _DonationPageState extends State<DonationPage> {
  List<Donation> registeredDonations = [];
  @override
  void initState() {
    super.initState();
    _loadDonations();
  }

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

  Future<void> _deleteDonation(Donation donation) async {
    DonationDb().deleteDonation(donation);
    _loadDonations(); // refresh list
  }

  void _openAddDonationOverlay() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) =>
          NewDonation(addNewDonation: _addDonation), //_addNewDonation),
      isScrollControlled: true,
    );
  }

  /* void _addNewDonation(Donation donation) async {
    setState(() {
      registeredDonations.add(donation);
    });
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Donations")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: DonationList(
              donationList: registeredDonations,
              onDeleteDonation: (donation) async {
                final int index = registeredDonations.indexOf(donation);
                if (index == -1) return;

                // remove from UI and DB immediately
                registeredDonations.removeAt(index);
                setState(() {});
                DonationDb().deleteDonation(donation);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Donation deleted'),
                    action: SnackBarAction(
                      label: 'Undo',
                      onPressed: () async {
                        // re-insert into DB and UI if user undoes
                        await DonationDb().insertDonation(donation);
                        setState(
                          () => registeredDonations.insert(index, donation),
                        );
                      },
                    ),
                    duration: Duration(seconds: 3),
                  ),
                );
                /*deleteItem<Donation>(
                  context: context,
                  list: registeredDonations,
                  item: donation,
                  onUndo: () => setState(() {}),
                );*/
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddDonationOverlay,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
