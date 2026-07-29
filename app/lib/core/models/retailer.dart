class Retailer {
  final String id;
  final String name;
  final String logo;
  final bool isAvailable;

  const Retailer({
    required this.id,
    required this.name,
    required this.logo,
    required this.isAvailable,
  });

  factory Retailer.fromJson(Map<String, dynamic> json) {
    return Retailer(
      id: json['id'] as String,
      name: json['name'] as String,
      logo: json['logo'] as String,
      isAvailable: json['isAvailable'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'isAvailable': isAvailable,
    };
  }

  Retailer copyWith({
    String? id,
    String? name,
    String? logo,
    bool? isAvailable,
  }) {
    return Retailer(
      id: id ?? this.id,
      name: name ?? this.name,
      logo: logo ?? this.logo,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  @override
  String toString() {
    return 'Retailer(id: $id, name: $name, isAvailable: $isAvailable)';
  }
}