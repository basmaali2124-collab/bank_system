enum CardType { 
  depit('Debit',5000), 
  credit('Credit',20000), 
  prepaid('Prepaid',2000); 
  final String label;
  final double limit;
  const CardType(this.label,this.limit);
   }
