class BankAccount {
  double _balance;

  BankAccount(this._balance);

  // Getter للرصيد
  double get balance => _balance;

  // Setter للرصيد (يرفض القيم السالبة)
  set balance(double amount) {
    if (amount >= 0) {
      _balance = amount;
    } else {
      print("خطأ: لا يمكن تعيين رصيد سالب!");
    }
  }

  // إيداع مبلغ
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("تم الإيداع بنجاح. الرصيد الحالي: ${balance}");
    } else {
      print("خطأ: يجب أن يكون مبلغ الإيداع موجباً!");
    }
  }

  // سحب مبلغ
  void withdraw(double amount) {
    if (amount > 0) {
      if (amount <= _balance) {
        _balance -= amount;
        print("تم السحب بنجاح. الرصيد الحالي: ${balance}");
      } else {
        print("خطأ: رصيد غير كافٍ!");
      }
    } else {
      print("خطأ: يجب أن يكون مبلغ السحب موجباً!");
    }
  }
}

void main() {
  // إنشاء حساب برصيد ابتدائي 1000
  var account = BankAccount(1000);
  print("الرصيد الابتدائي: ${account.balance}");

  // تجربة العمليات
  account.deposit(500);    // إيداع 500
  account.withdraw(200);   // سحب 200
  account.withdraw(2000);  // محاولة سحب مبلغ أكبر من الرصيد
  account.deposit(-100);   // محاولة إيداع مبلغ سالب
  account.balance = -500;  // محاولة تعيين رصيد سالب
}



