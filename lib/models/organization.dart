class Organization {
  final String id;
  final String name;
  final int duesAmount;
  final String frequency; // monthly, quarterly, annual
  final String stripeAccountId;

  Organization({
    required this.id,
    required this.name,
    required this.duesAmount,
    required this.frequency,
    required this.stripeAccountId,
  });

  factory Organization.fromMap(
      Map<String, dynamic> data, String documentId) {
    return Organization(
      id: documentId,
      name: data['name'] ?? '',
      duesAmount: data['duesAmount'] ?? 0,
      frequency: data['frequency'] ?? 'monthly',
      stripeAccountId: data['stripeAccountId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'duesAmount': duesAmount,
      'frequency': frequency,
      'stripeAccountId': stripeAccountId,
    };
  }
}
