import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../db_services/model/remainder.dart';
import '../db_services/services/db_services.dart';
import '../helper/backButton.dart';
import '../services/search_location.dart';
import 'allRemainders.dart';

class Addtask extends StatefulWidget {
  const Addtask({super.key});

  @override
  State<Addtask> createState() => _AddtaskState();
}

class _AddtaskState extends State<Addtask> {
  final TextEditingController _titleController = TextEditingController();

  DateTime? _selectedDateTime;
  GeoPoint? _selectedLocation;

  final DbServices _databaseService = DbServices();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 40,left: 20),
            child: Align(
                alignment: Alignment.topLeft,
                child: Backbutton()),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 25.0,left: 25,bottom: 10),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text("New Remainder",
              style: TextStyle(color: Colors.black,fontWeight: FontWeight.w700,fontFamily: "Poppins",fontSize: 22)
              ),
            ),
          ),
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Container(
              height: MediaQuery.sizeOf(context).height/8,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller:_titleController,
                    decoration: const InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: 'Title',
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: "Poppins"
                      ),
                    ),
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_drop_down_circle_outlined),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.camera_alt_outlined),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height/80,),
          GestureDetector(
            onTap: _pickDateTime,
            child: _SmallField(
              label: _selectedDateTime == null
                  ? 'Time'
                  : _selectedDateTime.toString(),
              icon: Icons.calendar_month_outlined,
            ),
          ),


          SizedBox(height: MediaQuery.sizeOf(context).height/80),


          GestureDetector(
            onTap: _pickLocation,
            child: _SmallField(
              label: _selectedLocation == null
                  ? 'Place'
                  : '${_selectedLocation!.latitude.toStringAsFixed(5)}, '
                  '${_selectedLocation!.longitude.toStringAsFixed(5)}',
              icon: Icons.location_on_outlined,
            ),
          ),


          SizedBox(height: MediaQuery.sizeOf(context).height/60,),

          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                    vertical: 14, horizontal: 12),
                side: const BorderSide(color: Colors.black, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.white,
              ),
              onPressed: () {},
              child: Row(
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color : Color.fromRGBO(251,202,54,1),
                    ),
                    child: const Icon(
                      Icons.notifications_none,
                      size: 22,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'My Remainders',
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Poppins",
                        fontSize: 17)
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height/3.5,),
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: ()=>Navigator.pop(context),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                        fontFamily: "Poppins"
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _saveReminder,
                    child: const Text(
                      'Save',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                          fontFamily: "Poppins"
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),

        builder: (context, child) {
          return Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: ColorScheme.dark(
                primary: Colors.teal,
                onPrimary: Colors.white,
                surface: Colors.grey[900]!,
                onSurface: Colors.white,
              ),
            ),
            child: child!,
          );
        }

    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),

        builder: (context, child) {
          return Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: ColorScheme.dark(
                primary: Colors.teal,
                onPrimary: Colors.white,
                surface: Colors.grey[900]!,
                onSurface: Colors.white,
              ),
            ),
            child: child!,
          );
        }
    );

    if (time == null) return;

    setState(() {
      _selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }
  Future<void> _pickLocation() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SearchLocation()),
    );

    if (result != null && mounted) {
      setState(() {
        _selectedLocation = GeoPoint(
          result['lat'],
          result['lng'],
        );
      });
    }
  }


  void _saveReminder() {
    if (_titleController.text.isEmpty ||
        _selectedDateTime == null ||
        _selectedLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    final remainder = Remainder(
      title: _titleController.text.trim(),
      location: _selectedLocation!,
      notify_after: Timestamp.fromDate(_selectedDateTime!),
      active: true,
      triggered: false,
    );

    _databaseService.addTodo(remainder);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => Allremainders()),
    );
  }


}

class _SmallField extends StatelessWidget {
  final String label;
  final IconData icon;

  const _SmallField({
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    const greyBg = Color(0xFFF2F2F2);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        height: MediaQuery.sizeOf(context).height/18,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: greyBg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Icon(icon, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }
}
