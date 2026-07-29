import '../models/user_context.dart';

class AppState {
  UserContext? userContext;
  bool isOnboarded;

  AppState({
    this.userContext,
    this.isOnboarded = false,
  });

  bool get hasLocation => userContext != null;

  void setUserContext(UserContext context) {
    userContext = context;
    isOnboarded = true;
  }

  void clearUserContext() {
    userContext = null;
    isOnboarded = false;
  }
}