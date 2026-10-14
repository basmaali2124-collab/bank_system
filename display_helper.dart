import 'bank_account.dart';
import 'user_type.dart';
class DisplayHelper {
static void displayAccount(BankAccount account,UserType role ) {
 
  print('Customer Name: ${account.customer.name}');
  print('Address: ${account.customer.address}');
  print('Account Number: ${account.accountNumber}');
  print('Card Type: ${account.card.label}');
  if(role ==UserType.customer)
 { print('Balance: ${account.balance}');}
  else {
    String balance = account.balance.toStringAsFixed(0);
    String maskedBalance =
        balance[0] + '*' * (balance.length - 1);
     print('Balance: $maskedBalance');
  }
}}