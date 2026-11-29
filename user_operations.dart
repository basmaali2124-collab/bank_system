import 'dart:io';

import 'bank_account.dart';
import 'display_helper.dart';
import 'account_storage.dart';
import 'user_type.dart';

void loginUser(List<BankAccount> accounts) {
  stdout.write('Enter your Accoount Number: ');
  String cardNumber = stdin.readLineSync() ?? '';

  BankAccount? foundAccount;
  for (BankAccount account in accounts) {
    if (account.accountNumber == cardNumber) {
      foundAccount = account;
      break;
    }
  }

  if (foundAccount == null) {
    print('Error: Account not found.');
    return;
  }

  BankAccount account = foundAccount;

  print('\nAccount found!');

  bool isLoggedIn = true;

  while (isLoggedIn) {
    print('\n===== User Menu =====');
    print('1. Display Account Information');
    print('2. Deposit Money');
    print('3. Withdraw Money');
    print('4. Logout');

    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    if (choice == '1') {
      DisplayHelper.displayAccount(account, UserType.customer);
    } else if (choice == '2') {
      stdout.write('Enter deposit amount: ');
      String input = stdin.readLineSync() ?? '';

      double? amount = double.tryParse(input);

      if (amount == null || amount <= 0) {
        print('Invalid amount.');
      } else {
        try {
          account.depositMoney(amount);
          saveAccounts(accounts);

          print('Deposit completed successfully!');
          DisplayHelper.displayAccount(account, UserType.customer);
        } catch (e) {
          print('Error: $e');
        }
      }
    } else if (choice == '3') {
      stdout.write('Enter withdrawal amount: ');
      String input = stdin.readLineSync() ?? '';

      double? amount = double.tryParse(input);

      if (amount == null || amount <= 0) {
        print('Invalid amount.');
      } else if (amount > account.card.limit) {
        print('Amount exceeds your card limit (${account.card.limit}).');
      } else {
        try {
          account.withdrawMoney(amount);
          saveAccounts(accounts);

          print('Withdrawal completed successfully!');
          DisplayHelper.displayAccount(account, UserType.customer);
        } catch (e) {
          print('Error: $e');
        }
      }
    } else if (choice == '4') {
      isLoggedIn = false;
      print('Logged out successfully.');
    } else {
      print('Invalid choice.');
    }
  }
}
