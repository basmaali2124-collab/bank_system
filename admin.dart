import 'bank_account.dart';

void showAdminAccounts(List<BankAccount> accounts) {
  if (accounts.isEmpty) {
    print('There are no accounts yet.');
    return;
  }

  print('\n===== All Bank Accounts =====');

  for (BankAccount account in accounts) {
    String balance = account.balance.toStringAsFixed(0);
    String maskedBalance =
        balance[0] + '*' * (balance.length - 1);

    print('Customer Name: ${account.customer.name}');
    print('Address: ${account.customer.address}');
    print('Account Number: ${account.accountNumber}');
    print('Card Type: ${account.card.label}');
    print('Balance: $maskedBalance');
    print('--------------------');
  }
}