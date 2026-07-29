import 'package:app/core/models/user_context.dart';

import 'mock_pin_data.dart';
import 'retailer_catalog.dart';

class PinService {
  Future<UserContext?> validatePin(String pin) async {
    // Simulate a network call
    await Future.delayed(const Duration(milliseconds: 500));

    final data = mockPinData[pin];

    if (data == null) {
      return null;
    }

    return UserContext(
      pinCode: pin,
      locality: data['locality'] as String,
      city: data['city'] as String,
      state: data['state'] as String,
      availableRetailers: (data['retailers'] as List<String>)
          .map((id) => RetailerCatalog.byId(id)!)
          .toList(),
    );
  }
}