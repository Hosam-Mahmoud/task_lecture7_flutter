class PasswordManager {
  String _password;

  PasswordManager(this._password);

  // Getter لكلمة المرور (يعرض نجوم بدلاً من الكلمة الفعلية)
  String get password => "****";

  set password(String newPassword) {
    if (newPassword.length >= 6) {
      _password = newPassword;
      print("تم تغيير كلمة المرور بنجاح!");
    } else {
      print("خطأ: كلمة المرور يجب أن تكون 6 أحرف على الأقل!");
    }
  }

  bool verifyPassword(String input) => input == _password;
}

void main() {
  var manager = PasswordManager("123456");
  print("كلمة المرور الحالية: ${manager.password}");

  // تجربة تغيير كلمة المرور
  manager.password = "newpass";  // كلمة مرور صالحة
  manager.password = "short";    // كلمة مرور قصيرة (مرفوضة)

  print("التحقق من كلمة المرور الصحيحة: ${manager.verifyPassword("newpass")}");
  print("التحقق من كلمة مرور خاطئة: ${manager.verifyPassword("wrong")}");
}