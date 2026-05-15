class NewNomineeState {
  final String nomineePensionId;
  final String nomineeName;
  final String nomineeRelationship;
  final String? nomineePensionIdError;
  final String? nomineeNameError;
  final String? nomineeRelationshipError;
  final bool isLoading;
  final String? error;
  NewNomineeState({
    required this.nomineePensionId,
    required this.nomineeName,
    required this.nomineeRelationship,
    this.nomineeNameError,
    this.nomineePensionIdError,
    this.nomineeRelationshipError,
    required this.isLoading,
    this.error,
  });

  NewNomineeState copyWith({
    String? nomineePensionId,
    String? nomineeName,
    String? nomineeRelationship,
    String? nomineePhone,
    String? nomineeNameError,
    String? nomineePensionIdError,
    String? nomineeRelationshipError,
    bool? isLoading,
    String? error,
  }) {
    return NewNomineeState(
      nomineePensionId: nomineePensionId ?? this.nomineePensionId,
      nomineeName: nomineeName ?? this.nomineeName,
      nomineeRelationship: nomineeRelationship ?? this.nomineeRelationship,
      nomineeNameError: nomineeNameError ?? this.nomineeNameError,
      nomineePensionIdError:
          nomineePensionIdError ?? this.nomineePensionIdError,
      nomineeRelationshipError:
          nomineeRelationshipError ?? this.nomineeRelationshipError,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  factory NewNomineeState.initial() {
    return NewNomineeState(
      nomineePensionId: '',
      nomineeName: '',
      nomineeRelationship: '',
      nomineeNameError: '',
      nomineePensionIdError: '',
      nomineeRelationshipError: '',
      isLoading: false,
    );
  }
}

class PensionerState {
  final bool isLoading;
  final String? error;
  final String? uid;
  final String? name;
  final String? relationship;
  final String? phone;
  final String? bankName;
  final String? accountNumber;
  final String? ifscCode;
  final String? biometricsType;
  final String? token;
  final String? url;
  final NewNomineeState newNomineeState;

  const PensionerState({
    required this.isLoading,
    this.error,
    this.uid,
    this.name,
    this.relationship,
    this.phone,
    this.bankName,
    this.accountNumber,
    this.ifscCode,
    this.biometricsType,
    this.token,
    this.url,
    required this.newNomineeState,
  });

  PensionerState copyWith({
    bool? isLoading,
    String? error,
    String? uid,
    String? name,
    String? relationship,
    String? phone,
    String? bankName,
    String? accountNumber,
    String? ifscCode,
    String? biometricsType,
    String? token,
    String? url,
    NewNomineeState? newNomineeState,
  }) {
    return PensionerState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      uid: uid ?? this.uid,
      name: name ?? this.name,
      relationship: relationship ?? this.relationship,
      phone: phone ?? this.phone,
      bankName: bankName ?? this.bankName,
      accountNumber: accountNumber ?? this.accountNumber,
      ifscCode: ifscCode ?? this.ifscCode,
      biometricsType: biometricsType ?? this.biometricsType,
      token: token ?? this.token,
      url: url ?? this.url,
      newNomineeState: newNomineeState ?? this.newNomineeState,
    );
  }

  factory PensionerState.initial() {
    return PensionerState(
      isLoading: false,
      newNomineeState: NewNomineeState.initial(),
    );
  }
}
