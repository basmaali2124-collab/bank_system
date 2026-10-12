
import 'dart:convert';
import 'dart:io';

import 'bank_account.dart';

final File accountsFile = File('accounts.json');

List<BankAccount> loadAccounts() {
  if (!accountsFile.existsSync()) {
    return [];
  }

  String content = accountsFile.readAsStringSync();

  if (content.isEmpty) {
    return [];
  }

  List<dynamic> data = jsonDecode(content);

  return data.map((item) {
    return BankAccount.fromMap(
      Map<String, dynamic>.from(item),
    );
  }).toList();
}

void saveAccounts(List<BankAccount> accounts) {
  List<Map<String, dynamic>> data =
      accounts.map((account) => account.toMap()).toList();

  accountsFile.writeAsStringSync(jsonEncode(data));
}
