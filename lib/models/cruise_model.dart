/// MODEL: data only, without Flutter widgets or UI logic.
class CruiseModel {
  final String name;
  final String location;
  final String description;
  final String phone;
  final double latitude;
  final double longitude;
  final List<String> packages;
  final int initialStars;

  const CruiseModel({
    required this.name,
    required this.location,
    required this.description,
    required this.phone,
    required this.latitude,
    required this.longitude,
    required this.packages,
    required this.initialStars,
  });

  static const rajangRiver = CruiseModel(
    name: 'Rajang River Express Cruise',
    location: 'Sibu Waterfront, Sarawak',
    description: 'Experience the heart of Sibu along Malaysia\'s longest river, '
        'the Rajang. Cruise past historic temples, timber boats, and '
        'waterfront settlements while exploring authentic Sarawak hospitality.',
    phone: '+6084333333', // Demonstration number only; replace with operator number.
    latitude: 2.2878,
    longitude: 111.8281,
    initialStars: 43,
    packages: [
      'Private River Cruise',
      'Sunset Cruise',
      'Sunrise Cruise',
      'Rural Cruise',
      'SMI Park Cruise',
    ],
  );
}
