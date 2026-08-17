class Contact {
  final String name;
  final String phone;

  Contact({
    required this.name,
    required this.phone,
  });

  // Convert Contact object to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
    };
  }

  // Convert JSON to Contact object
  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
}