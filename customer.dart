class Customer {
  static int _counter=1000;
  String _id;
  String _nationalId;
  String _name;
  String _address;
  int _cardNumber;
  Customer({
    required String id,
    required String name,
    required String address,
    required String nationalId,
  }) : _id = id,
       _name = name,
       _address = address,
       _nationalId=nationalId,
       _cardNumber=++_counter{ if(nationalId.length!=14){
      throw Exception("national ID should be 14 digit");
    }
    _nationalId = nationalId;}

  String get id => _id;
  String get name => _name;
  String get address => _address;
  String get nationalId => _nationalId;
  int get  cardNumber =>_cardNumber;
  void set id(String id) {
    _id = id;
  }

  void set name(String name) {
    _name = name;
  }

  void set address(String address) {
    _address = address;
  }

  void set nationalId(String nationalId) {
    if(nationalId.length!=14){
      throw Exception("national ID should be 14 digit");
    }
    _nationalId = nationalId;
  }
Map<String, dynamic> toMap() {
  return {
    'id': _id,
    'name': _name,
    'address': _address,
    'nationalId': _nationalId,
    'cardNumber':_cardNumber
  };
}

Customer.fromMap(Map<String, dynamic> map)
    : _id = map['id'],
      _name = map['name'],
      _address = map['address'],
      _nationalId = map['nationalId'],
      _cardNumber=map['cardNumber'];
      
  
}
