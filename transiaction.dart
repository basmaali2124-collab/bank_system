import 'transiaction_type.dart';

class Transiaction {
  TransiactionType _transiactionType;
  double _amount;
  bool _status;
  DateTime _dateTime; 
  Transiaction({
  required TransiactionType transiactionType,
  required double amount,
  required bool status,
  required DateTime dateTime,
  
   }):_transiactionType=transiactionType,_amount=amount,_status=status,_dateTime=dateTime;//_bankAccount=bankAccount;

  TransiactionType get transiactionType => _transiactionType;
  double get amount => _amount;
  bool get status =>_status;
 DateTime get dateTime=> _dateTime;
 
}