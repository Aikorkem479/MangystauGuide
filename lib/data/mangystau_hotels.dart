import '../models/hotel.dart';

class MangystauHotels {
  static List<Hotel> getHotels() {
    return [
      Hotel(
        id: '1',
        name: 'Rixos Water World Aktau',
        location: 'Ақтау, Маңғыстау облысы',
        price: 35000,
        rating: 4.8,
        imageUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
        amenities: ['Wi-Fi', 'Бассейн', 'Спа', 'Ресторан'],
      ),
      Hotel(
        id: '2',
        name: 'Grand Hotel Victory',
        location: 'Ақтау, Маңғыстау облысы',
        price: 20000,
        rating: 4.6,
        imageUrl: 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800&q=80',
        amenities: ['Wi-Fi', 'Парковка', 'Ресторан', 'Конференц-зал'],
      ),
      Hotel(
        id: '3',
        name: 'Hotel Caspian',
        location: 'Ақтау, Маңғыстау облысы',
        price: 15000,
        rating: 4.5,
        imageUrl: 'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800&q=80',
        amenities: ['Wi-Fi', 'Теңіз көрінісі', 'Ресторан'],
      ),
      Hotel(
        id: '4',
        name: 'Aktau Plaza Hotel',
        location: 'Ақтау, Маңғыстау облысы',
        price: 18000,
        rating: 4.4,
        imageUrl: 'https://images.unsplash.com/photo-1596436889106-be35e843f974?w=800&q=80',
        amenities: ['Wi-Fi', 'Фитнес', 'Ресторан', 'Бар'],
      ),
      Hotel(
        id: '5',
        name: 'Hotel Zhasulan',
        location: 'Ақтау, Маңғыстау облысы',
        price: 12000,
        rating: 4.3,
        imageUrl: 'https://images.unsplash.com/photo-1618773928121-c32242e63f39?w=800&q=80',
        amenities: ['Wi-Fi', 'Парковка', 'Ресторан'],
      ),
      Hotel(
        id: '6',
        name: 'Caspian Resort',
        location: 'Ақтау, Маңғыстау облысы',
        price: 25000,
        rating: 4.7,
        imageUrl: 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800&q=80',
        amenities: ['Wi-Fi', 'Пляж', 'Бассейн', 'Ресторан', 'Спа'],
      ),
    ];
  }
}

