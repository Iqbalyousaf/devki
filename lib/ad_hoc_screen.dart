import 'package:flutter/material.dart';

class CreateAdHocScreen extends StatelessWidget {
  const CreateAdHocScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 2,
        titleSpacing: 16,
        title: Text(
          "DAVKI",
          style: TextStyle(
            fontSize: isWeb ? 50 : 40,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.login_outlined),
            color: Colors.black,
            onPressed: () {
              Navigator.pop(context); // Go back
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: isWeb
              ? ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: const _FormSection(),
          )
              : const _FormSection(),
        ),
      ),
    );
  }
}

class _FormSection extends StatefulWidget {
  const _FormSection();

  @override
  State<_FormSection> createState() => _FormSectionState();
}

class _FormSectionState extends State<_FormSection> {
  String? selectedSite;
  String? selectedAdHocType;
  DateTime? selectedDate;

  final List<String> sites = ['Site A', 'Site B', 'Site C'];
  final List<String> adHocTypes = ['Type 1', 'Type 2', 'Type 3'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Center(
          child: const Text(
            'Create Ad Hoc',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 20),

        // Site Dropdown
        const Text('Site *'),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
          hint: const Text('Select a site'),
          value: selectedSite,
          items: sites
              .map((site) => DropdownMenuItem(value: site, child: Text(site)))
              .toList(),
          onChanged: (val) => setState(() => selectedSite = val),
        ),
        const SizedBox(height: 20),

        // Date & Time Picker (aligned + icon outside)
        const Text('Date & Time *'),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: InkWell(
                onTap: _selectDate,
                child: InputDecorator(
                  decoration: const InputDecoration(

                    border: OutlineInputBorder(),
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  ),
                  child: Text(

                    selectedDate != null
                        ? "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}"
                        : 'Select date',
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(

              flex: 1,
              child: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: _selectDate,
              ),
            ),
            Expanded(
                flex: 2,
                child: Container()),
          ],
        ),
        const SizedBox(height: 20),

        // Ad Hoc Type Dropdown
        const Text('Ad Hoc Type'),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
          hint: const Text('Select an ad hoc type (Optional)'),
          value: selectedAdHocType,
          items: adHocTypes
              .map((type) => DropdownMenuItem(value: type, child: Text(type)))
              .toList(),
          onChanged: (val) => setState(() => selectedAdHocType = val),
        ),
        const SizedBox(height: 30),

        Center(
          child: OutlinedButton(
            onPressed: () {
              // Future backend call
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Text('Create Ad Hoc'),
            ),
          ),
        ),
      ],
    );
  }

  void _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      setState(() => selectedDate = date);
    }
  }
}
