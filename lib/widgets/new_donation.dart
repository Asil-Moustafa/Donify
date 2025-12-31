import 'package:donify/models/donation.dart';
import 'package:donify/utils/show_flash.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class NewDonation extends StatefulWidget {
  const NewDonation({super.key, required this.addNewDonation});
  final void Function(Donation) addNewDonation;
  @override
  State<NewDonation> createState() => _NewDonationState();
}

class _NewDonationState extends State<NewDonation> {
  final _titleController = TextEditingController();
  final _infoController = TextEditingController();
  Location _selectedLocation = Location.beirut;
  DateTime _selectedDate = DateTime.now();
  Category _selectedCategory = Category.money;

  void _submitExpenseForm() {
    if (_titleController.text.trim().isEmpty ||
        _infoController.text.trim().isEmpty) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Invalid Input'),
          content: Text(
            'Please make sure you enter a valid title, description.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },
              child: Text('close'),
            ),
          ],
        ),
      );
      return;
    }
    Donation newDonation = Donation(
      id: Uuid().v4(),
      title: _titleController.text,
      info: _infoController.text,
      date: _selectedDate,
      category: _selectedCategory,
      location: _selectedLocation,
    );
    widget.addNewDonation(newDonation);
    Navigator.pop(context);
    showFlush(context, 'donation');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _titleController,
            maxLength: 50,
            decoration: InputDecoration(
              labelText: 'Donation Title',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _infoController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(DateFormat.yMd().format(_selectedDate)),
                  Icon(Icons.calendar_month),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),
          DropdownButtonFormField<Category>(
            value: _selectedCategory,
            decoration: InputDecoration(
              labelText: 'Category',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            items: Category.values
                .map(
                  (category) => DropdownMenuItem(
                    value: category,
                    child: Text(category.name.toUpperCase()),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              setState(() => _selectedCategory = value);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<Location>(
            value: _selectedLocation,
            decoration: InputDecoration(
              labelText: 'Location',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            items: Location.values
                .map(
                  (location) => DropdownMenuItem(
                    value: location,
                    child: Text(location.name.toUpperCase()),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              setState(() => _selectedLocation = value);
            },
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _submitExpenseForm,
                child: const Text('Save Donation'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
