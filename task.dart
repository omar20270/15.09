//  Q1
//  Create a class BankAccount with a private field _balance.
//- Add a getter balance that returns the balance.
//- Add a setter balance that prevents setting it to a negative value (print 'Invalid balance' if attempted).
//- In main(), demonstrate creating an account, updating the balance, and trying to set a negative  balance.

// class BankAccount {
//   double _balance;

//   BankAccount(this._balance);

//   double get balance => _balance;

//   set balance(double amount) {
//     if (amount < 0) {
//       print('Invalid balance');
//     } else {
//       _balance = amount;
//     }
//   }
// }

// void main() {
//   BankAccount account = BankAccount(1000);
//   print(account.balance); // 1000

//   account.balance = 500;
//   print(account.balance); // 500

//   account.balance = -100; // Invalid balance
//   print(account.balance); // 500
// }
clasas BankAccount{
int _balance;
BankAccount(this._balance);
int get balance=>_balance;
set balance(int amount){
  if(amount<0){
    print('Invalid balance');
  }else{
    _balance=amount;
  }
}
}

void main(){
  BankAccount account= BankAccount(2200);
  print(account.balance);
  account.balance=-500;
  print(account.balance);
}