import 'package:flutter/material.dart';
import '../../widgets/review_card.dart';
import '../../models/review.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample reviews data
    final reviews = [
      Review(
        id: '1',
        userName: 'Айгүл',
        rating: 5,
        comment: 'Өте әдемі жер! Ұсынылады!',
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Review(
        id: '2',
        userName: 'Бауыржан',
        rating: 4,
        comment: 'Жақсы сервис, бірақ бағасы биік.',
        date: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Review(
        id: '3',
        userName: 'Мәдина',
        rating: 5,
        comment: 'Керемет тәжірибе! Қайтадан келемін.',
        date: DateTime.now().subtract(const Duration(days: 7)),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Пікірлер мен рейтингтер'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: reviews.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: ReviewCard(review: reviews[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddReviewDialog(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddReviewDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Пікір қосу'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Атыңыз',
              ),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Пікір',
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Болдырмау'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Пікір қосылды')),
              );
            },
            child: const Text('Қосу'),
          ),
        ],
      ),
    );
  }
}

