import 'dart:io';

import 'bank_account.dart';
import 'card_type.dart';
import 'customer.dart';
import 'account_storage.dart';
import 'display_helper.dart';
import 'user_type.dart';

void createAccount(List<BankAccount> accounts) {
  stdout.write('Enter your name: ');
  String name = stdin.readLineSync() ?? '';

  stdout.write('Enter your address: ');
  String address = stdin.readLineSync() ?? '';

  stdout.write('Enter your national ID: ');
  String nationalId = stdin.readLineSync() ?? '';
  for (BankAccount account in accounts) {
    if (account.customer.nationalId == nationalId) {
      print('This National ID already exists. Account was not created.');
      return;
    }
  }

  stdout.write('Enter your account number: ');
  String accountNumber = stdin.readLineSync() ?? '';

  print('\nChoose card type:');
  print('1. Debit');
  print('2. Credit');
  print('3. Prepaid');

  stdout.write('Your choice: ');
  String? cardChoice = stdin.readLineSync();

  CardType? selectedCard;

  if (cardChoice == '1') {
    selectedCard = CardType.depit;
  } else if (cardChoice == '2') {
    selectedCard = CardType.credit;
  } else if (cardChoice == '3') {
    selectedCard = CardType.prepaid;
  }

  if (selectedCard == null) {
    print('Invalid card type. Account was not created.');
    return;
  }

  try {
    Customer customer = Customer(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      address: address,
      nationalId: nationalId,
    );

    BankAccount account = BankAccount(
      accountNumber: accountNumber,
      customer: customer,
      card: selectedCard,
    );

    accounts.add(account);
    saveAccounts(accounts);

    print('\nAccount created and saved successfully!');
    DisplayHelper.displayAccount(account, UserType.customer);
  } catch (e) {
    print('Error: $e');
  }
}
