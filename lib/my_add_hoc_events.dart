import 'package:flutter/material.dart';

class AdHocEventsScreen extends StatelessWidget {
  const AdHocEventsScreen({super.key});

  final List<Map<String, String>> events = const [
    {
      'date': '12/05/2025',
      'time': '19:00 - 21:00',
      'location': 'Marina Mirage',
      'title': 'Amazon Training',
      'status': 'active',
    },
    {
      'date': '13/05/2025',
      'time': '19:00 - 21:00',
      'location': 'Marina Mirage',
      'title': 'Amazon Training',
    },
    {
      'date': '23/05/2025',
      'time': '07:00 - 09:00',
      'location': 'Brickworks',
      'title': 'Parking Attendant',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 2,
        backgroundColor: Colors.white,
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
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context); // back to previous screen
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'My Ad Hoc Events',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: events.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final event = events[index];
                    final isActive = event['status'] == 'active';

                    return Container(
                      decoration: BoxDecoration(
                        color: isActive ? Colors.green[100] : Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${event['date']}  •  ${event['location']}',
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 6),
                          Text('Time: ${event['time'] ?? ''}'),
                          Text('Title: ${event['title'] ?? ''}'),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 14),
                        side: BorderSide(color: Colors.grey.shade400),
                      ),
                      child: const Text('Start Event'),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 14),
                        side: BorderSide(color: Colors.grey.shade400),
                      ),
                      child: const Text('Stop Event'),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
