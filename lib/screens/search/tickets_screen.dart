import 'package:flutter/material.dart';
import '../../widgets/ticket_card.dart';
import '../../models/ticket.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample tickets data
    final tickets = [
      Ticket(
        id: '1',
        type: 'Ұшақ',
        from: 'Алматы',
        to: 'Астана',
        price: 15000,
        date: DateTime.now().add(const Duration(days: 7)),
      ),
      Ticket(
        id: '2',
        type: 'Пойыз',
        from: 'Алматы',
        to: 'Шымкент',
        price: 5000,
        date: DateTime.now().add(const Duration(days: 10)),
      ),
      Ticket(
        id: '3',
        type: 'Автобус',
        from: 'Астана',
        to: 'Алматы',
        price: 3000,
        date: DateTime.now().add(const Duration(days: 5)),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Билеттер'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Қайдан',
                    prefixIcon: Icon(Icons.flight_takeoff),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Қайда',
                    prefixIcon: Icon(Icons.flight_land),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Күні',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  readOnly: true,
                  onTap: () {
                    // Show date picker
                  },
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Search tickets
                    },
                    child: const Text('Іздеу'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: tickets.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: TicketCard(ticket: tickets[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

