class MyValidators {
  static String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Unesite ime i prezime";
    }
    if (value.trim().length < 3) {
      return "Ime mora imati bar 3 karaktera";
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Unesite email adresu";
    }
    if (!RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
        .hasMatch(value)) {
      return "Unesite ispravnu email adresu";
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Unesite lozinku";
    }
    if (value.length < 6) {
      return "Lozinka mora imati bar 6 karaktera";
    }
    return null;
  }

  static String? repeatPasswordValidator({String? value, String? password}) {
    if (value != password) {
      return "Lozinke se ne poklapaju";
    }
    return null;
  }
}