class Account {
  final int? id;
  final String name;
  final AccountType type;
  final double balance;
  final String? description;

  Account({
    this.id,
    required this.name,
    required this.type,
    required this.balance,
    this.description,
  });

  Account copyWith({
    int? id,
    String? name,
    AccountType? type,
    double? balance,
    String? description,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      balance: balance ?? this.balance,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type.toString(),
      'balance': balance,
      'description': description,
    };
  }

  factory Account.fromMap(Map<String, dynamic> map) {
    return Account(
      id: map['id'],
      name: map['name'],
      type: AccountType.values.firstWhere(
        (e) => e.toString() == map['type'],
      ),
      balance: map['balance'],
      description: map['description'],
    );
  }
}

enum AccountType { checking, savings, creditCard, loan }