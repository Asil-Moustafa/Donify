import 'package:donify/models/donation.dart';
import 'package:donify/widgets/donation_item.dart';
import 'package:flutter/material.dart';

class DonationList extends StatelessWidget {
  const DonationList({
    super.key,
    required this.donationList,
    required this.onDeleteDonation,
  });
  final List<Donation> donationList;
  final void Function(Donation) onDeleteDonation;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: donationList.length,
      itemBuilder: (context, index) => Dismissible(
        background: Container(
          padding: EdgeInsets.only(left: 12),
          color: Colors.red,
          alignment: Alignment.centerLeft,
          child: Icon(Icons.delete, color: Colors.white, size: 25),
        ),
        key: ValueKey(donationList[index]),
        child: DonationItem(donation: donationList[index]),
        onDismissed: (direction) {
          onDeleteDonation(donationList[index]);
        },
      ),
    );
  }
}
