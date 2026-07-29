import 'package:app/core/models/retailer.dart';

class UserContext {
  final String pinCode;
  final String locality;
  final String city;
  final String state;
  final List<Retailer> availableRetailers;

  const UserContext({
    required this.pinCode,
    required this.locality,
    required this.city,
    required this.state,
    required this.availableRetailers,
  });
}