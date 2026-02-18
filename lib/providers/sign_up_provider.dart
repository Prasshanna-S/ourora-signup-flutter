import 'package:flutter/foundation.dart';

enum SignUpState { phoneEntry, otpVerification, postAuth }

class SignUpProvider extends ChangeNotifier {
  String _phoneNumber = '';
  SignUpState _state = SignUpState.phoneEntry;

  String get phoneNumber => _phoneNumber;
  SignUpState get state => _state;

  void setPhoneNumber(String number) {
    _phoneNumber = number;
    notifyListeners();
  }

  void goToOtp() {
    _state = SignUpState.otpVerification;
    notifyListeners();
  }

  void goToPostAuth() {
    _state = SignUpState.postAuth;
    notifyListeners();
  }

  void reset() {
    _phoneNumber = '';
    _state = SignUpState.phoneEntry;
    notifyListeners();
  }
}
