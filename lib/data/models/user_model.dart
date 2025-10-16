class UserModel {
  final String uuid;
  final String firstName;
  final String lastName;
  final String pictureUrl;
  final int age;
  final String city;
  final String country;

  UserModel({
    required this.uuid,
    required this.firstName,
    required this.lastName,
    required this.pictureUrl,
    required this.age,
    required this.city,
    required this.country,
  });

  // Getter for full name
  String get fullName => '$firstName $lastName';

  // Convert JSON from API to UserModel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uuid: json['login']['uuid'],
      firstName: json['name']['first'],
      lastName: json['name']['last'],
      pictureUrl: json['picture']['large'],
      age: json['dob']['age'],
      city: json['location']['city'],
      country: json['location']['country'],
    );
  }
}
