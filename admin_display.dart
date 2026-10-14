import 'display_helper.dart';
import 'bank_account.dart';
import 'user_type.dart';
class adminDisplay {
static void showAdminAccounts(List<BankAccount> accounts) {
  if (accounts.isEmpty) {
    print('There are no accounts yet.');
    return;
  }

  print('\n===== All Bank Accounts =====');

  for (BankAccount account in accounts) {
    DisplayHelper.displayAccount(account, UserType.admin);
    print('--------------------');
   
  }
}}

