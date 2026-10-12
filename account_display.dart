import 'bank_account.dart';

void displayAccount(BankAccount account) {
  print('Customer Name: ${account.customer.name}');
  print('Address: ${account.customer.address}');
  print('Account Number: ${account.accountNumber}');
  print('Card Type: ${account.card.label}');
  print('Balance: ${account.balance}');
}