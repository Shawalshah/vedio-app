/// Wallet/Bank Model for Payment Methods
class WalletModel {
  final String id;
  final String userId;
  final WalletType type;
  final String country;
  final String countryCode;
  final String accountName;
  final String accountNumber;
  final String? bankName;
  final String? walletProvider;
  final String? routingNumber;
  final String? swiftCode;
  final String? iban;
  final bool isDefault;
  final DateTime createdAt;

  WalletModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.country,
    required this.countryCode,
    required this.accountName,
    required this.accountNumber,
    this.bankName,
    this.walletProvider,
    this.routingNumber,
    this.swiftCode,
    this.iban,
    this.isDefault = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  /// Get masked account number
  String get maskedAccountNumber {
    if (accountNumber.length <= 4) return accountNumber;
    final lastFour = accountNumber.substring(accountNumber.length - 4);
    return '****$lastFour';
  }

  /// Get display name based on type
  String get displayName {
    if (type == WalletType.bank) {
      return bankName ?? 'Bank Account';
    }
    return walletProvider ?? 'Wallet';
  }

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      type: WalletType.fromString(json['type']),
      country: json['country'] ?? '',
      countryCode: json['country_code'] ?? '',
      accountName: json['account_name'] ?? '',
      accountNumber: json['account_number'] ?? '',
      bankName: json['bank_name'],
      walletProvider: json['wallet_provider'],
      routingNumber: json['routing_number'],
      swiftCode: json['swift_code'],
      iban: json['iban'],
      isDefault: json['is_default'] ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'type': type.value,
      'country': country,
      'country_code': countryCode,
      'account_name': accountName,
      'account_number': accountNumber,
      'bank_name': bankName,
      'wallet_provider': walletProvider,
      'routing_number': routingNumber,
      'swift_code': swiftCode,
      'iban': iban,
      'is_default': isDefault,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

/// Wallet Type Enum
enum WalletType {
  bank('bank'),
  wallet('wallet');

  final String value;
  const WalletType(this.value);

  static WalletType fromString(String? value) {
    switch (value) {
      case 'bank':
        return WalletType.bank;
      case 'wallet':
        return WalletType.wallet;
      default:
        return WalletType.bank;
    }
  }
}

/// Country Model for Wallet Selection
class CountryModel {
  final String name;
  final String code;
  final String flag;
  final String currency;
  final List<String> supportedWallets;
  final bool hasBankSupport;

  const CountryModel({
    required this.name,
    required this.code,
    required this.flag,
    required this.currency,
    required this.supportedWallets,
    this.hasBankSupport = true,
  });

  /// Predefined countries with wallet support
  static const List<CountryModel> countries = [
    CountryModel(
      name: 'United States',
      code: 'US',
      flag: '🇺🇸',
      currency: 'USD',
      supportedWallets: ['PayPal', 'Venmo', 'Cash App', 'Zelle'],
    ),
    CountryModel(
      name: 'United Kingdom',
      code: 'GB',
      flag: '🇬🇧',
      currency: 'GBP',
      supportedWallets: ['PayPal', 'Wise', 'Revolut'],
    ),
    CountryModel(
      name: 'Pakistan',
      code: 'PK',
      flag: '🇵🇰',
      currency: 'PKR',
      supportedWallets: ['JazzCash', 'Easypaisa', 'SadaPay', 'NayaPay'],
    ),
    CountryModel(
      name: 'India',
      code: 'IN',
      flag: '🇮🇳',
      currency: 'INR',
      supportedWallets: ['PayTM', 'PhonePe', 'Google Pay', 'BHIM UPI'],
    ),
    CountryModel(
      name: 'Germany',
      code: 'DE',
      flag: '🇩🇪',
      currency: 'EUR',
      supportedWallets: ['PayPal', 'N26', 'Wise', 'Revolut'],
    ),
    CountryModel(
      name: 'Canada',
      code: 'CA',
      flag: '🇨🇦',
      currency: 'CAD',
      supportedWallets: ['PayPal', 'Interac e-Transfer', 'Wealthsimple Cash'],
    ),
    CountryModel(
      name: 'Australia',
      code: 'AU',
      flag: '🇦🇺',
      currency: 'AUD',
      supportedWallets: ['PayPal', 'Wise', 'Up Bank'],
    ),
    CountryModel(
      name: 'UAE',
      code: 'AE',
      flag: '🇦🇪',
      currency: 'AED',
      supportedWallets: ['PayPal', 'Apple Pay', 'Samsung Pay'],
    ),
    CountryModel(
      name: 'Saudi Arabia',
      code: 'SA',
      flag: '🇸🇦',
      currency: 'SAR',
      supportedWallets: ['STC Pay', 'Apple Pay', 'Mada Pay'],
    ),
    CountryModel(
      name: 'Bangladesh',
      code: 'BD',
      flag: '🇧🇩',
      currency: 'BDT',
      supportedWallets: ['bKash', 'Nagad', 'Rocket'],
    ),
    CountryModel(
      name: 'Indonesia',
      code: 'ID',
      flag: '🇮🇩',
      currency: 'IDR',
      supportedWallets: ['GoPay', 'OVO', 'Dana', 'ShopeePay'],
    ),
    CountryModel(
      name: 'Malaysia',
      code: 'MY',
      flag: '🇲🇾',
      currency: 'MYR',
      supportedWallets: ['Touch n Go', 'GrabPay', 'Boost'],
    ),
    CountryModel(
      name: 'Philippines',
      code: 'PH',
      flag: '🇵🇭',
      currency: 'PHP',
      supportedWallets: ['GCash', 'Maya', 'PayMaya'],
    ),
    CountryModel(
      name: 'Nigeria',
      code: 'NG',
      flag: '🇳🇬',
      currency: 'NGN',
      supportedWallets: ['OPay', 'Palmpay', 'Kuda'],
    ),
    CountryModel(
      name: 'South Africa',
      code: 'ZA',
      flag: '🇿🇦',
      currency: 'ZAR',
      supportedWallets: ['PayPal', 'SnapScan', 'Zapper'],
    ),
  ];
}
