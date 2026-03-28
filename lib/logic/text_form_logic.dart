class TextFormLogic {
  static String? validateEmail(String? email) {
    if (email!.isEmpty) {
      return "Email cannot be empty";
    } else if (!email.contains("@")) {
      return "invalid email address";
    } else if (!email.contains(".com")) {
      return "invalid email address";
    } else {
      return null;
    }
  }

  static String? validatePassword(String? password) {
    final hasUppercase = RegExp(r'[A-Z]');
    final hasSymbol = RegExp(r'[!@#$%^&*(),.?":{}|<>]');

    if (password!.isEmpty) {
      return "Password cannot be empty";
    } else if (password.length < 6) {
      return "Passeord cannot be less than six";
    } else if (!password.contains(hasUppercase)) {
      return "Password must contain an upper case";
    } else if (!password.contains(hasSymbol)) {
      return 'Password must conatin one character';
    } else {
      return null;
    }
  }

  static String? validateName(String? name) {
    final hasNumber = RegExp(r'[0-9]');

    if (name!.isEmpty) {
      return "Name cannot be empty";
    } else if (name.length < 4) {
      return "Name should contain full name";
    } else if (name.contains(hasNumber)) {
      return "Name cannot contain numbers";
    } else {
      return null;
    }
  }
}
