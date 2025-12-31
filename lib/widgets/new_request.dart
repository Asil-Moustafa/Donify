import 'package:donify/models/donation.dart';
import 'package:donify/models/request.dart';
import 'package:donify/utils/show_flash.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class NewRequest extends StatefulWidget {
  const NewRequest({super.key, required this.addNewRequest});
  final void Function(Request) addNewRequest;
  @override
  State<NewRequest> createState() => _NewRequestState();
}

class _NewRequestState extends State<NewRequest> {
  final _nameController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  Location _selectedLocation = Location.beirut;
  Category _selectedCategory = Category.money;
  Status _requestStatus = Status.pending;
  DateTime _selectedDate = DateTime.now();

  /*Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }*/

  void _submitExpenseForm() {
    var phone = int.tryParse(_phoneNumberController.text);
    var phoneIsInvalid = phone == null || phone <= 0;
    if (_nameController.text.trim().isEmpty ||
        _phoneNumberController.text.trim().isEmpty ||
        phoneIsInvalid) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Invalid Input'),
          content: Text(
            'Please make sure you enter a valid name, phoneNumber.',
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
    Request newRequest = Request(
      id: Uuid().v4(),
      name: _nameController.text,
      phoneNumber: int.tryParse(_phoneNumberController.text) ?? 0,
      location: _selectedLocation,
      date: _selectedDate,
      category: _selectedCategory,
      status: _requestStatus,
    );
    widget.addNewRequest(newRequest);
    Navigator.pop(context);
    showFlush(context, 'request');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _nameController,
            maxLength: 50,
            decoration: InputDecoration(
              labelText: 'User Name',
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
                  controller: _phoneNumberController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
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
                child: const Text('Save Request'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
