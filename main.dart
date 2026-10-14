
import 'dart:io';

import 'bank_account.dart';
import 'account_storage.dart';
import 'create_account.dart';
import 'user_operations.dart';
import 'admin_display.dart';

void main() {
  List<BankAccount> accounts = loadAccounts();

  bool isRunning = true;

  while (isRunning) {
    print('\n===== Bank System =====');
    print('1. User');
    print('2. Admin');
    print('3. Exit');

    stdout.write('Choose your role: ');
    String? role = stdin.readLineSync();

    if (role == '1') {
      print('\n1. Login');
      print('2. Create Account');

      stdout.write('Choose an option: ');
      String? choice = stdin.readLineSync();

      if (choice == '1') {
        loginUser(accounts);
      } else if (choice == '2') {
        createAccount(accounts);
      } else {
        print('Invalid choice.');
      }
    } else if (role == '2') {
     adminDisplay.showAdminAccounts(accounts);
    } else if (role == '3') {
      isRunning = false;
      print('Goodbye!');
    } else {
      print('Invalid role.');
    }
  }
}
