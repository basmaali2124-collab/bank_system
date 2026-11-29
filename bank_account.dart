import 'card_type.dart';
import 'customer.dart';
import 'transiaction.dart';
import 'transiaction_type.dart';

class BankAccount {
  String _accountNumber;
  double _balance;
  Customer _customer;
  CardType _card;
  List<Transiaction> _transiactions;
  BankAccount({
    required String accountNumber,
    required Customer customer,
    required CardType card,
  }) : _customer = customer,
       _accountNumber = accountNumber,
       _balance = 0,
       _transiactions = [],
       _card = card;

  double get balance {
    return _balance;
  }

  String get accountNumber {
    return _accountNumber;
  }

  CardType get card {
    return _card;
  }

  List<Transiaction> get transiactions {
    return List.unmodifiable(_transiactions);
  }

  void set card(CardType card) {
    _card = card;
  }

  void set balance(double balance) {
    if (balance < 0) {
      throw Exception("balance can't be negative");
    }
    _balance = balance;
  }

  double depositMoney(double funds) {
    if (funds > 0) {
      _balance += funds;
      _transiactions.add(
        Transiaction(
          dateTime: DateTime.now(),
          transiactionType: TransiactionType.deposit,
          amount: funds,
          status: true,
        ),
      );

      return _balance;
    } else {
      _transiactions.add(
        Transiaction(
          dateTime: DateTime.now(),
          transiactionType: TransiactionType.deposit,
          amount: funds,
          status: false,
        ),
      );

      throw Exception('funds can\'t be negative');
    }
  }

  double withdrawMoney(double funds) {
    if (funds > 0 && funds <= _balance) {
      _balance -= funds;
      _transiactions.add(
        Transiaction(
          dateTime: DateTime.now(),
          transiactionType: TransiactionType.withdraw,
          amount: funds,
          status: true,
        ),
      );

      return _balance;
    } else {
      _transiactions.add(
        Transiaction(
          dateTime: DateTime.now(),
          transiactionType: TransiactionType.withdraw,
          amount: funds,
          status: false,
        ),
      );

      throw Exception('funds can\'t be negative or bigger than balance');
    }
  }

  String get maskedBalance {
    String amount = _balance.toStringAsFixed(0);
    return amount[0] + '*' * (amount.length - 1);
  }

  Customer get customer => _customer;

  Map<String, dynamic> toMap() {
    return {
      'accountNumber': _accountNumber,
      'balance': _balance,
      'customer': _customer.toMap(),
      'card': _card.name,
    };
  }

  BankAccount.fromMap(Map<String, dynamic> map)
    : _accountNumber = map['accountNumber'],
      _balance = (map['balance'] as num).toDouble(),
      _customer = Customer.fromMap(Map<String, dynamic>.from(map['customer'])),
      _transiactions = [],
      _card = CardType.values.firstWhere((card) => card.name == map['card']);
}
