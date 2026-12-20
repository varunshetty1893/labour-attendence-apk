// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ownerNameMeta =
      const VerificationMeta('ownerName');
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
      'owner_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _businessNameMeta =
      const VerificationMeta('businessName');
  @override
  late final GeneratedColumn<String> businessName = GeneratedColumn<String>(
      'business_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('PaintTrack'));
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _languageCodeMeta =
      const VerificationMeta('languageCode');
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
      'language_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en'));
  static const VerificationMeta _currencyCodeMeta =
      const VerificationMeta('currencyCode');
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
      'currency_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('INR'));
  static const VerificationMeta _halfDayMethodMeta =
      const VerificationMeta('halfDayMethod');
  @override
  late final GeneratedColumn<String> halfDayMethod = GeneratedColumn<String>(
      'half_day_method', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('percent'));
  static const VerificationMeta _halfDayPercentMeta =
      const VerificationMeta('halfDayPercent');
  @override
  late final GeneratedColumn<int> halfDayPercent = GeneratedColumn<int>(
      'half_day_percent', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(50));
  static const VerificationMeta _halfDayFixedPaiseMeta =
      const VerificationMeta('halfDayFixedPaise');
  @override
  late final GeneratedColumn<int> halfDayFixedPaise = GeneratedColumn<int>(
      'half_day_fixed_paise', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _roundingUnitPaiseMeta =
      const VerificationMeta('roundingUnitPaise');
  @override
  late final GeneratedColumn<int> roundingUnitPaise = GeneratedColumn<int>(
      'rounding_unit_paise', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(100));
  static const VerificationMeta _settlementDayMeta =
      const VerificationMeta('settlementDay');
  @override
  late final GeneratedColumn<int> settlementDay = GeneratedColumn<int>(
      'settlement_day', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(7));
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        ownerName,
        businessName,
        phone,
        languageCode,
        currencyCode,
        halfDayMethod,
        halfDayPercent,
        halfDayFixedPaise,
        roundingUnitPaise,
        settlementDay,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(Insertable<Profile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('owner_name')) {
      context.handle(_ownerNameMeta,
          ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta));
    }
    if (data.containsKey('business_name')) {
      context.handle(
          _businessNameMeta,
          businessName.isAcceptableOrUnknown(
              data['business_name']!, _businessNameMeta));
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('language_code')) {
      context.handle(
          _languageCodeMeta,
          languageCode.isAcceptableOrUnknown(
              data['language_code']!, _languageCodeMeta));
    }
    if (data.containsKey('currency_code')) {
      context.handle(
          _currencyCodeMeta,
          currencyCode.isAcceptableOrUnknown(
              data['currency_code']!, _currencyCodeMeta));
    }
    if (data.containsKey('half_day_method')) {
      context.handle(
          _halfDayMethodMeta,
          halfDayMethod.isAcceptableOrUnknown(
              data['half_day_method']!, _halfDayMethodMeta));
    }
    if (data.containsKey('half_day_percent')) {
      context.handle(
          _halfDayPercentMeta,
          halfDayPercent.isAcceptableOrUnknown(
              data['half_day_percent']!, _halfDayPercentMeta));
    }
    if (data.containsKey('half_day_fixed_paise')) {
      context.handle(
          _halfDayFixedPaiseMeta,
          halfDayFixedPaise.isAcceptableOrUnknown(
              data['half_day_fixed_paise']!, _halfDayFixedPaiseMeta));
    }
    if (data.containsKey('rounding_unit_paise')) {
      context.handle(
          _roundingUnitPaiseMeta,
          roundingUnitPaise.isAcceptableOrUnknown(
              data['rounding_unit_paise']!, _roundingUnitPaiseMeta));
    }
    if (data.containsKey('settlement_day')) {
      context.handle(
          _settlementDayMeta,
          settlementDay.isAcceptableOrUnknown(
              data['settlement_day']!, _settlementDayMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      ownerName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}owner_name'])!,
      businessName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business_name'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      languageCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language_code'])!,
      currencyCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency_code'])!,
      halfDayMethod: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}half_day_method'])!,
      halfDayPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}half_day_percent'])!,
      halfDayFixedPaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}half_day_fixed_paise']),
      roundingUnitPaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}rounding_unit_paise'])!,
      settlementDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}settlement_day'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String ownerName;
  final String businessName;
  final String? phone;
  final String languageCode;
  final String currencyCode;
  final String halfDayMethod;
  final int halfDayPercent;
  final int? halfDayFixedPaise;
  final int roundingUnitPaise;
  final int settlementDay;
  final int version;
  final String createdAt;
  final String updatedAt;
  const Profile(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.ownerName,
      required this.businessName,
      this.phone,
      required this.languageCode,
      required this.currencyCode,
      required this.halfDayMethod,
      required this.halfDayPercent,
      this.halfDayFixedPaise,
      required this.roundingUnitPaise,
      required this.settlementDay,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['owner_name'] = Variable<String>(ownerName);
    map['business_name'] = Variable<String>(businessName);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['language_code'] = Variable<String>(languageCode);
    map['currency_code'] = Variable<String>(currencyCode);
    map['half_day_method'] = Variable<String>(halfDayMethod);
    map['half_day_percent'] = Variable<int>(halfDayPercent);
    if (!nullToAbsent || halfDayFixedPaise != null) {
      map['half_day_fixed_paise'] = Variable<int>(halfDayFixedPaise);
    }
    map['rounding_unit_paise'] = Variable<int>(roundingUnitPaise);
    map['settlement_day'] = Variable<int>(settlementDay);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      ownerName: Value(ownerName),
      businessName: Value(businessName),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      languageCode: Value(languageCode),
      currencyCode: Value(currencyCode),
      halfDayMethod: Value(halfDayMethod),
      halfDayPercent: Value(halfDayPercent),
      halfDayFixedPaise: halfDayFixedPaise == null && nullToAbsent
          ? const Value.absent()
          : Value(halfDayFixedPaise),
      roundingUnitPaise: Value(roundingUnitPaise),
      settlementDay: Value(settlementDay),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Profile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      businessName: serializer.fromJson<String>(json['businessName']),
      phone: serializer.fromJson<String?>(json['phone']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      halfDayMethod: serializer.fromJson<String>(json['halfDayMethod']),
      halfDayPercent: serializer.fromJson<int>(json['halfDayPercent']),
      halfDayFixedPaise: serializer.fromJson<int?>(json['halfDayFixedPaise']),
      roundingUnitPaise: serializer.fromJson<int>(json['roundingUnitPaise']),
      settlementDay: serializer.fromJson<int>(json['settlementDay']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'ownerName': serializer.toJson<String>(ownerName),
      'businessName': serializer.toJson<String>(businessName),
      'phone': serializer.toJson<String?>(phone),
      'languageCode': serializer.toJson<String>(languageCode),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'halfDayMethod': serializer.toJson<String>(halfDayMethod),
      'halfDayPercent': serializer.toJson<int>(halfDayPercent),
      'halfDayFixedPaise': serializer.toJson<int?>(halfDayFixedPaise),
      'roundingUnitPaise': serializer.toJson<int>(roundingUnitPaise),
      'settlementDay': serializer.toJson<int>(settlementDay),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Profile copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? ownerName,
          String? businessName,
          Value<String?> phone = const Value.absent(),
          String? languageCode,
          String? currencyCode,
          String? halfDayMethod,
          int? halfDayPercent,
          Value<int?> halfDayFixedPaise = const Value.absent(),
          int? roundingUnitPaise,
          int? settlementDay,
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      Profile(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        ownerName: ownerName ?? this.ownerName,
        businessName: businessName ?? this.businessName,
        phone: phone.present ? phone.value : this.phone,
        languageCode: languageCode ?? this.languageCode,
        currencyCode: currencyCode ?? this.currencyCode,
        halfDayMethod: halfDayMethod ?? this.halfDayMethod,
        halfDayPercent: halfDayPercent ?? this.halfDayPercent,
        halfDayFixedPaise: halfDayFixedPaise.present
            ? halfDayFixedPaise.value
            : this.halfDayFixedPaise,
        roundingUnitPaise: roundingUnitPaise ?? this.roundingUnitPaise,
        settlementDay: settlementDay ?? this.settlementDay,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      businessName: data.businessName.present
          ? data.businessName.value
          : this.businessName,
      phone: data.phone.present ? data.phone.value : this.phone,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      halfDayMethod: data.halfDayMethod.present
          ? data.halfDayMethod.value
          : this.halfDayMethod,
      halfDayPercent: data.halfDayPercent.present
          ? data.halfDayPercent.value
          : this.halfDayPercent,
      halfDayFixedPaise: data.halfDayFixedPaise.present
          ? data.halfDayFixedPaise.value
          : this.halfDayFixedPaise,
      roundingUnitPaise: data.roundingUnitPaise.present
          ? data.roundingUnitPaise.value
          : this.roundingUnitPaise,
      settlementDay: data.settlementDay.present
          ? data.settlementDay.value
          : this.settlementDay,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('ownerName: $ownerName, ')
          ..write('businessName: $businessName, ')
          ..write('phone: $phone, ')
          ..write('languageCode: $languageCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('halfDayMethod: $halfDayMethod, ')
          ..write('halfDayPercent: $halfDayPercent, ')
          ..write('halfDayFixedPaise: $halfDayFixedPaise, ')
          ..write('roundingUnitPaise: $roundingUnitPaise, ')
          ..write('settlementDay: $settlementDay, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      ownerName,
      businessName,
      phone,
      languageCode,
      currencyCode,
      halfDayMethod,
      halfDayPercent,
      halfDayFixedPaise,
      roundingUnitPaise,
      settlementDay,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.ownerName == this.ownerName &&
          other.businessName == this.businessName &&
          other.phone == this.phone &&
          other.languageCode == this.languageCode &&
          other.currencyCode == this.currencyCode &&
          other.halfDayMethod == this.halfDayMethod &&
          other.halfDayPercent == this.halfDayPercent &&
          other.halfDayFixedPaise == this.halfDayFixedPaise &&
          other.roundingUnitPaise == this.roundingUnitPaise &&
          other.settlementDay == this.settlementDay &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> ownerName;
  final Value<String> businessName;
  final Value<String?> phone;
  final Value<String> languageCode;
  final Value<String> currencyCode;
  final Value<String> halfDayMethod;
  final Value<int> halfDayPercent;
  final Value<int?> halfDayFixedPaise;
  final Value<int> roundingUnitPaise;
  final Value<int> settlementDay;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.businessName = const Value.absent(),
    this.phone = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.halfDayMethod = const Value.absent(),
    this.halfDayPercent = const Value.absent(),
    this.halfDayFixedPaise = const Value.absent(),
    this.roundingUnitPaise = const Value.absent(),
    this.settlementDay = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    this.ownerName = const Value.absent(),
    this.businessName = const Value.absent(),
    this.phone = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.halfDayMethod = const Value.absent(),
    this.halfDayPercent = const Value.absent(),
    this.halfDayFixedPaise = const Value.absent(),
    this.roundingUnitPaise = const Value.absent(),
    this.settlementDay = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Profile> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? ownerName,
    Expression<String>? businessName,
    Expression<String>? phone,
    Expression<String>? languageCode,
    Expression<String>? currencyCode,
    Expression<String>? halfDayMethod,
    Expression<int>? halfDayPercent,
    Expression<int>? halfDayFixedPaise,
    Expression<int>? roundingUnitPaise,
    Expression<int>? settlementDay,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (ownerName != null) 'owner_name': ownerName,
      if (businessName != null) 'business_name': businessName,
      if (phone != null) 'phone': phone,
      if (languageCode != null) 'language_code': languageCode,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (halfDayMethod != null) 'half_day_method': halfDayMethod,
      if (halfDayPercent != null) 'half_day_percent': halfDayPercent,
      if (halfDayFixedPaise != null) 'half_day_fixed_paise': halfDayFixedPaise,
      if (roundingUnitPaise != null) 'rounding_unit_paise': roundingUnitPaise,
      if (settlementDay != null) 'settlement_day': settlementDay,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? ownerName,
      Value<String>? businessName,
      Value<String?>? phone,
      Value<String>? languageCode,
      Value<String>? currencyCode,
      Value<String>? halfDayMethod,
      Value<int>? halfDayPercent,
      Value<int?>? halfDayFixedPaise,
      Value<int>? roundingUnitPaise,
      Value<int>? settlementDay,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return ProfilesCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      ownerName: ownerName ?? this.ownerName,
      businessName: businessName ?? this.businessName,
      phone: phone ?? this.phone,
      languageCode: languageCode ?? this.languageCode,
      currencyCode: currencyCode ?? this.currencyCode,
      halfDayMethod: halfDayMethod ?? this.halfDayMethod,
      halfDayPercent: halfDayPercent ?? this.halfDayPercent,
      halfDayFixedPaise: halfDayFixedPaise ?? this.halfDayFixedPaise,
      roundingUnitPaise: roundingUnitPaise ?? this.roundingUnitPaise,
      settlementDay: settlementDay ?? this.settlementDay,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (businessName.present) {
      map['business_name'] = Variable<String>(businessName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (halfDayMethod.present) {
      map['half_day_method'] = Variable<String>(halfDayMethod.value);
    }
    if (halfDayPercent.present) {
      map['half_day_percent'] = Variable<int>(halfDayPercent.value);
    }
    if (halfDayFixedPaise.present) {
      map['half_day_fixed_paise'] = Variable<int>(halfDayFixedPaise.value);
    }
    if (roundingUnitPaise.present) {
      map['rounding_unit_paise'] = Variable<int>(roundingUnitPaise.value);
    }
    if (settlementDay.present) {
      map['settlement_day'] = Variable<int>(settlementDay.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('ownerName: $ownerName, ')
          ..write('businessName: $businessName, ')
          ..write('phone: $phone, ')
          ..write('languageCode: $languageCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('halfDayMethod: $halfDayMethod, ')
          ..write('halfDayPercent: $halfDayPercent, ')
          ..write('halfDayFixedPaise: $halfDayFixedPaise, ')
          ..write('roundingUnitPaise: $roundingUnitPaise, ')
          ..write('settlementDay: $settlementDay, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkersTable extends Workers with TableInfo<$WorkersTable, Worker> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workerCodeMeta =
      const VerificationMeta('workerCode');
  @override
  late final GeneratedColumn<String> workerCode = GeneratedColumn<String>(
      'worker_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fullNameMeta =
      const VerificationMeta('fullName');
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
      'full_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _workerTypeMeta =
      const VerificationMeta('workerType');
  @override
  late final GeneratedColumn<String> workerType = GeneratedColumn<String>(
      'worker_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerRatePaiseMeta =
      const VerificationMeta('customerRatePaise');
  @override
  late final GeneratedColumn<int> customerRatePaise = GeneratedColumn<int>(
      'customer_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _workerRatePaiseMeta =
      const VerificationMeta('workerRatePaise');
  @override
  late final GeneratedColumn<int> workerRatePaise = GeneratedColumn<int>(
      'worker_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _commissionRatePaiseMeta =
      const VerificationMeta('commissionRatePaise');
  @override
  late final GeneratedColumn<int> commissionRatePaise = GeneratedColumn<int>(
      'commission_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _joinedDateMeta =
      const VerificationMeta('joinedDate');
  @override
  late final GeneratedColumn<String> joinedDate = GeneratedColumn<String>(
      'joined_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        workerCode,
        fullName,
        phone,
        workerType,
        customerRatePaise,
        workerRatePaise,
        commissionRatePaise,
        joinedDate,
        isActive,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workers';
  @override
  VerificationContext validateIntegrity(Insertable<Worker> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('worker_code')) {
      context.handle(
          _workerCodeMeta,
          workerCode.isAcceptableOrUnknown(
              data['worker_code']!, _workerCodeMeta));
    } else if (isInserting) {
      context.missing(_workerCodeMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(_fullNameMeta,
          fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta));
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('worker_type')) {
      context.handle(
          _workerTypeMeta,
          workerType.isAcceptableOrUnknown(
              data['worker_type']!, _workerTypeMeta));
    } else if (isInserting) {
      context.missing(_workerTypeMeta);
    }
    if (data.containsKey('customer_rate_paise')) {
      context.handle(
          _customerRatePaiseMeta,
          customerRatePaise.isAcceptableOrUnknown(
              data['customer_rate_paise']!, _customerRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_customerRatePaiseMeta);
    }
    if (data.containsKey('worker_rate_paise')) {
      context.handle(
          _workerRatePaiseMeta,
          workerRatePaise.isAcceptableOrUnknown(
              data['worker_rate_paise']!, _workerRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_workerRatePaiseMeta);
    }
    if (data.containsKey('commission_rate_paise')) {
      context.handle(
          _commissionRatePaiseMeta,
          commissionRatePaise.isAcceptableOrUnknown(
              data['commission_rate_paise']!, _commissionRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_commissionRatePaiseMeta);
    }
    if (data.containsKey('joined_date')) {
      context.handle(
          _joinedDateMeta,
          joinedDate.isAcceptableOrUnknown(
              data['joined_date']!, _joinedDateMeta));
    } else if (isInserting) {
      context.missing(_joinedDateMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Worker map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Worker(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      workerCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_code'])!,
      fullName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}full_name'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      workerType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_type'])!,
      customerRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}customer_rate_paise'])!,
      workerRatePaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}worker_rate_paise'])!,
      commissionRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}commission_rate_paise'])!,
      joinedDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}joined_date'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WorkersTable createAlias(String alias) {
    return $WorkersTable(attachedDatabase, alias);
  }
}

class Worker extends DataClass implements Insertable<Worker> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String workerCode;
  final String fullName;
  final String? phone;
  final String workerType;
  final int customerRatePaise;
  final int workerRatePaise;
  final int commissionRatePaise;
  final String joinedDate;
  final bool isActive;
  final int version;
  final String createdAt;
  final String updatedAt;
  const Worker(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.workerCode,
      required this.fullName,
      this.phone,
      required this.workerType,
      required this.customerRatePaise,
      required this.workerRatePaise,
      required this.commissionRatePaise,
      required this.joinedDate,
      required this.isActive,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['worker_code'] = Variable<String>(workerCode);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['worker_type'] = Variable<String>(workerType);
    map['customer_rate_paise'] = Variable<int>(customerRatePaise);
    map['worker_rate_paise'] = Variable<int>(workerRatePaise);
    map['commission_rate_paise'] = Variable<int>(commissionRatePaise);
    map['joined_date'] = Variable<String>(joinedDate);
    map['is_active'] = Variable<bool>(isActive);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  WorkersCompanion toCompanion(bool nullToAbsent) {
    return WorkersCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      workerCode: Value(workerCode),
      fullName: Value(fullName),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      workerType: Value(workerType),
      customerRatePaise: Value(customerRatePaise),
      workerRatePaise: Value(workerRatePaise),
      commissionRatePaise: Value(commissionRatePaise),
      joinedDate: Value(joinedDate),
      isActive: Value(isActive),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Worker.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Worker(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      workerCode: serializer.fromJson<String>(json['workerCode']),
      fullName: serializer.fromJson<String>(json['fullName']),
      phone: serializer.fromJson<String?>(json['phone']),
      workerType: serializer.fromJson<String>(json['workerType']),
      customerRatePaise: serializer.fromJson<int>(json['customerRatePaise']),
      workerRatePaise: serializer.fromJson<int>(json['workerRatePaise']),
      commissionRatePaise:
          serializer.fromJson<int>(json['commissionRatePaise']),
      joinedDate: serializer.fromJson<String>(json['joinedDate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'workerCode': serializer.toJson<String>(workerCode),
      'fullName': serializer.toJson<String>(fullName),
      'phone': serializer.toJson<String?>(phone),
      'workerType': serializer.toJson<String>(workerType),
      'customerRatePaise': serializer.toJson<int>(customerRatePaise),
      'workerRatePaise': serializer.toJson<int>(workerRatePaise),
      'commissionRatePaise': serializer.toJson<int>(commissionRatePaise),
      'joinedDate': serializer.toJson<String>(joinedDate),
      'isActive': serializer.toJson<bool>(isActive),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Worker copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? workerCode,
          String? fullName,
          Value<String?> phone = const Value.absent(),
          String? workerType,
          int? customerRatePaise,
          int? workerRatePaise,
          int? commissionRatePaise,
          String? joinedDate,
          bool? isActive,
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      Worker(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        workerCode: workerCode ?? this.workerCode,
        fullName: fullName ?? this.fullName,
        phone: phone.present ? phone.value : this.phone,
        workerType: workerType ?? this.workerType,
        customerRatePaise: customerRatePaise ?? this.customerRatePaise,
        workerRatePaise: workerRatePaise ?? this.workerRatePaise,
        commissionRatePaise: commissionRatePaise ?? this.commissionRatePaise,
        joinedDate: joinedDate ?? this.joinedDate,
        isActive: isActive ?? this.isActive,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Worker copyWithCompanion(WorkersCompanion data) {
    return Worker(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      workerCode:
          data.workerCode.present ? data.workerCode.value : this.workerCode,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      phone: data.phone.present ? data.phone.value : this.phone,
      workerType:
          data.workerType.present ? data.workerType.value : this.workerType,
      customerRatePaise: data.customerRatePaise.present
          ? data.customerRatePaise.value
          : this.customerRatePaise,
      workerRatePaise: data.workerRatePaise.present
          ? data.workerRatePaise.value
          : this.workerRatePaise,
      commissionRatePaise: data.commissionRatePaise.present
          ? data.commissionRatePaise.value
          : this.commissionRatePaise,
      joinedDate:
          data.joinedDate.present ? data.joinedDate.value : this.joinedDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Worker(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerCode: $workerCode, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('workerType: $workerType, ')
          ..write('customerRatePaise: $customerRatePaise, ')
          ..write('workerRatePaise: $workerRatePaise, ')
          ..write('commissionRatePaise: $commissionRatePaise, ')
          ..write('joinedDate: $joinedDate, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      workerCode,
      fullName,
      phone,
      workerType,
      customerRatePaise,
      workerRatePaise,
      commissionRatePaise,
      joinedDate,
      isActive,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Worker &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.workerCode == this.workerCode &&
          other.fullName == this.fullName &&
          other.phone == this.phone &&
          other.workerType == this.workerType &&
          other.customerRatePaise == this.customerRatePaise &&
          other.workerRatePaise == this.workerRatePaise &&
          other.commissionRatePaise == this.commissionRatePaise &&
          other.joinedDate == this.joinedDate &&
          other.isActive == this.isActive &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkersCompanion extends UpdateCompanion<Worker> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> workerCode;
  final Value<String> fullName;
  final Value<String?> phone;
  final Value<String> workerType;
  final Value<int> customerRatePaise;
  final Value<int> workerRatePaise;
  final Value<int> commissionRatePaise;
  final Value<String> joinedDate;
  final Value<bool> isActive;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const WorkersCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.workerCode = const Value.absent(),
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.workerType = const Value.absent(),
    this.customerRatePaise = const Value.absent(),
    this.workerRatePaise = const Value.absent(),
    this.commissionRatePaise = const Value.absent(),
    this.joinedDate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkersCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String workerCode,
    required String fullName,
    this.phone = const Value.absent(),
    required String workerType,
    required int customerRatePaise,
    required int workerRatePaise,
    required int commissionRatePaise,
    required String joinedDate,
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        workerCode = Value(workerCode),
        fullName = Value(fullName),
        workerType = Value(workerType),
        customerRatePaise = Value(customerRatePaise),
        workerRatePaise = Value(workerRatePaise),
        commissionRatePaise = Value(commissionRatePaise),
        joinedDate = Value(joinedDate),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Worker> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? workerCode,
    Expression<String>? fullName,
    Expression<String>? phone,
    Expression<String>? workerType,
    Expression<int>? customerRatePaise,
    Expression<int>? workerRatePaise,
    Expression<int>? commissionRatePaise,
    Expression<String>? joinedDate,
    Expression<bool>? isActive,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (workerCode != null) 'worker_code': workerCode,
      if (fullName != null) 'full_name': fullName,
      if (phone != null) 'phone': phone,
      if (workerType != null) 'worker_type': workerType,
      if (customerRatePaise != null) 'customer_rate_paise': customerRatePaise,
      if (workerRatePaise != null) 'worker_rate_paise': workerRatePaise,
      if (commissionRatePaise != null)
        'commission_rate_paise': commissionRatePaise,
      if (joinedDate != null) 'joined_date': joinedDate,
      if (isActive != null) 'is_active': isActive,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkersCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? workerCode,
      Value<String>? fullName,
      Value<String?>? phone,
      Value<String>? workerType,
      Value<int>? customerRatePaise,
      Value<int>? workerRatePaise,
      Value<int>? commissionRatePaise,
      Value<String>? joinedDate,
      Value<bool>? isActive,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return WorkersCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      workerCode: workerCode ?? this.workerCode,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      workerType: workerType ?? this.workerType,
      customerRatePaise: customerRatePaise ?? this.customerRatePaise,
      workerRatePaise: workerRatePaise ?? this.workerRatePaise,
      commissionRatePaise: commissionRatePaise ?? this.commissionRatePaise,
      joinedDate: joinedDate ?? this.joinedDate,
      isActive: isActive ?? this.isActive,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (workerCode.present) {
      map['worker_code'] = Variable<String>(workerCode.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (workerType.present) {
      map['worker_type'] = Variable<String>(workerType.value);
    }
    if (customerRatePaise.present) {
      map['customer_rate_paise'] = Variable<int>(customerRatePaise.value);
    }
    if (workerRatePaise.present) {
      map['worker_rate_paise'] = Variable<int>(workerRatePaise.value);
    }
    if (commissionRatePaise.present) {
      map['commission_rate_paise'] = Variable<int>(commissionRatePaise.value);
    }
    if (joinedDate.present) {
      map['joined_date'] = Variable<String>(joinedDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkersCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerCode: $workerCode, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('workerType: $workerType, ')
          ..write('customerRatePaise: $customerRatePaise, ')
          ..write('workerRatePaise: $workerRatePaise, ')
          ..write('commissionRatePaise: $commissionRatePaise, ')
          ..write('joinedDate: $joinedDate, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkerRateHistoriesTable extends WorkerRateHistories
    with TableInfo<$WorkerRateHistoriesTable, WorkerRateHistory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkerRateHistoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workerIdMeta =
      const VerificationMeta('workerId');
  @override
  late final GeneratedColumn<String> workerId = GeneratedColumn<String>(
      'worker_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES workers (id)'));
  static const VerificationMeta _customerRatePaiseMeta =
      const VerificationMeta('customerRatePaise');
  @override
  late final GeneratedColumn<int> customerRatePaise = GeneratedColumn<int>(
      'customer_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _workerRatePaiseMeta =
      const VerificationMeta('workerRatePaise');
  @override
  late final GeneratedColumn<int> workerRatePaise = GeneratedColumn<int>(
      'worker_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _commissionRatePaiseMeta =
      const VerificationMeta('commissionRatePaise');
  @override
  late final GeneratedColumn<int> commissionRatePaise = GeneratedColumn<int>(
      'commission_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _effectiveFromMeta =
      const VerificationMeta('effectiveFrom');
  @override
  late final GeneratedColumn<String> effectiveFrom = GeneratedColumn<String>(
      'effective_from', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        workerId,
        customerRatePaise,
        workerRatePaise,
        commissionRatePaise,
        effectiveFrom,
        reason,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'worker_rate_histories';
  @override
  VerificationContext validateIntegrity(Insertable<WorkerRateHistory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('worker_id')) {
      context.handle(_workerIdMeta,
          workerId.isAcceptableOrUnknown(data['worker_id']!, _workerIdMeta));
    } else if (isInserting) {
      context.missing(_workerIdMeta);
    }
    if (data.containsKey('customer_rate_paise')) {
      context.handle(
          _customerRatePaiseMeta,
          customerRatePaise.isAcceptableOrUnknown(
              data['customer_rate_paise']!, _customerRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_customerRatePaiseMeta);
    }
    if (data.containsKey('worker_rate_paise')) {
      context.handle(
          _workerRatePaiseMeta,
          workerRatePaise.isAcceptableOrUnknown(
              data['worker_rate_paise']!, _workerRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_workerRatePaiseMeta);
    }
    if (data.containsKey('commission_rate_paise')) {
      context.handle(
          _commissionRatePaiseMeta,
          commissionRatePaise.isAcceptableOrUnknown(
              data['commission_rate_paise']!, _commissionRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_commissionRatePaiseMeta);
    }
    if (data.containsKey('effective_from')) {
      context.handle(
          _effectiveFromMeta,
          effectiveFrom.isAcceptableOrUnknown(
              data['effective_from']!, _effectiveFromMeta));
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkerRateHistory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkerRateHistory(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      workerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_id'])!,
      customerRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}customer_rate_paise'])!,
      workerRatePaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}worker_rate_paise'])!,
      commissionRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}commission_rate_paise'])!,
      effectiveFrom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}effective_from'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WorkerRateHistoriesTable createAlias(String alias) {
    return $WorkerRateHistoriesTable(attachedDatabase, alias);
  }
}

class WorkerRateHistory extends DataClass
    implements Insertable<WorkerRateHistory> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String workerId;
  final int customerRatePaise;
  final int workerRatePaise;
  final int commissionRatePaise;
  final String effectiveFrom;
  final String? reason;
  final String createdAt;
  final String updatedAt;
  const WorkerRateHistory(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.workerId,
      required this.customerRatePaise,
      required this.workerRatePaise,
      required this.commissionRatePaise,
      required this.effectiveFrom,
      this.reason,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['worker_id'] = Variable<String>(workerId);
    map['customer_rate_paise'] = Variable<int>(customerRatePaise);
    map['worker_rate_paise'] = Variable<int>(workerRatePaise);
    map['commission_rate_paise'] = Variable<int>(commissionRatePaise);
    map['effective_from'] = Variable<String>(effectiveFrom);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  WorkerRateHistoriesCompanion toCompanion(bool nullToAbsent) {
    return WorkerRateHistoriesCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      workerId: Value(workerId),
      customerRatePaise: Value(customerRatePaise),
      workerRatePaise: Value(workerRatePaise),
      commissionRatePaise: Value(commissionRatePaise),
      effectiveFrom: Value(effectiveFrom),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkerRateHistory.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkerRateHistory(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      workerId: serializer.fromJson<String>(json['workerId']),
      customerRatePaise: serializer.fromJson<int>(json['customerRatePaise']),
      workerRatePaise: serializer.fromJson<int>(json['workerRatePaise']),
      commissionRatePaise:
          serializer.fromJson<int>(json['commissionRatePaise']),
      effectiveFrom: serializer.fromJson<String>(json['effectiveFrom']),
      reason: serializer.fromJson<String?>(json['reason']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'workerId': serializer.toJson<String>(workerId),
      'customerRatePaise': serializer.toJson<int>(customerRatePaise),
      'workerRatePaise': serializer.toJson<int>(workerRatePaise),
      'commissionRatePaise': serializer.toJson<int>(commissionRatePaise),
      'effectiveFrom': serializer.toJson<String>(effectiveFrom),
      'reason': serializer.toJson<String?>(reason),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  WorkerRateHistory copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? workerId,
          int? customerRatePaise,
          int? workerRatePaise,
          int? commissionRatePaise,
          String? effectiveFrom,
          Value<String?> reason = const Value.absent(),
          String? createdAt,
          String? updatedAt}) =>
      WorkerRateHistory(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        workerId: workerId ?? this.workerId,
        customerRatePaise: customerRatePaise ?? this.customerRatePaise,
        workerRatePaise: workerRatePaise ?? this.workerRatePaise,
        commissionRatePaise: commissionRatePaise ?? this.commissionRatePaise,
        effectiveFrom: effectiveFrom ?? this.effectiveFrom,
        reason: reason.present ? reason.value : this.reason,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WorkerRateHistory copyWithCompanion(WorkerRateHistoriesCompanion data) {
    return WorkerRateHistory(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      workerId: data.workerId.present ? data.workerId.value : this.workerId,
      customerRatePaise: data.customerRatePaise.present
          ? data.customerRatePaise.value
          : this.customerRatePaise,
      workerRatePaise: data.workerRatePaise.present
          ? data.workerRatePaise.value
          : this.workerRatePaise,
      commissionRatePaise: data.commissionRatePaise.present
          ? data.commissionRatePaise.value
          : this.commissionRatePaise,
      effectiveFrom: data.effectiveFrom.present
          ? data.effectiveFrom.value
          : this.effectiveFrom,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkerRateHistory(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('customerRatePaise: $customerRatePaise, ')
          ..write('workerRatePaise: $workerRatePaise, ')
          ..write('commissionRatePaise: $commissionRatePaise, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      workerId,
      customerRatePaise,
      workerRatePaise,
      commissionRatePaise,
      effectiveFrom,
      reason,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkerRateHistory &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.workerId == this.workerId &&
          other.customerRatePaise == this.customerRatePaise &&
          other.workerRatePaise == this.workerRatePaise &&
          other.commissionRatePaise == this.commissionRatePaise &&
          other.effectiveFrom == this.effectiveFrom &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkerRateHistoriesCompanion extends UpdateCompanion<WorkerRateHistory> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> workerId;
  final Value<int> customerRatePaise;
  final Value<int> workerRatePaise;
  final Value<int> commissionRatePaise;
  final Value<String> effectiveFrom;
  final Value<String?> reason;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const WorkerRateHistoriesCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.workerId = const Value.absent(),
    this.customerRatePaise = const Value.absent(),
    this.workerRatePaise = const Value.absent(),
    this.commissionRatePaise = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkerRateHistoriesCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String workerId,
    required int customerRatePaise,
    required int workerRatePaise,
    required int commissionRatePaise,
    required String effectiveFrom,
    this.reason = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        workerId = Value(workerId),
        customerRatePaise = Value(customerRatePaise),
        workerRatePaise = Value(workerRatePaise),
        commissionRatePaise = Value(commissionRatePaise),
        effectiveFrom = Value(effectiveFrom),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WorkerRateHistory> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? workerId,
    Expression<int>? customerRatePaise,
    Expression<int>? workerRatePaise,
    Expression<int>? commissionRatePaise,
    Expression<String>? effectiveFrom,
    Expression<String>? reason,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (workerId != null) 'worker_id': workerId,
      if (customerRatePaise != null) 'customer_rate_paise': customerRatePaise,
      if (workerRatePaise != null) 'worker_rate_paise': workerRatePaise,
      if (commissionRatePaise != null)
        'commission_rate_paise': commissionRatePaise,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkerRateHistoriesCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? workerId,
      Value<int>? customerRatePaise,
      Value<int>? workerRatePaise,
      Value<int>? commissionRatePaise,
      Value<String>? effectiveFrom,
      Value<String?>? reason,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return WorkerRateHistoriesCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      workerId: workerId ?? this.workerId,
      customerRatePaise: customerRatePaise ?? this.customerRatePaise,
      workerRatePaise: workerRatePaise ?? this.workerRatePaise,
      commissionRatePaise: commissionRatePaise ?? this.commissionRatePaise,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (workerId.present) {
      map['worker_id'] = Variable<String>(workerId.value);
    }
    if (customerRatePaise.present) {
      map['customer_rate_paise'] = Variable<int>(customerRatePaise.value);
    }
    if (workerRatePaise.present) {
      map['worker_rate_paise'] = Variable<int>(workerRatePaise.value);
    }
    if (commissionRatePaise.present) {
      map['commission_rate_paise'] = Variable<int>(commissionRatePaise.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<String>(effectiveFrom.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkerRateHistoriesCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('customerRatePaise: $customerRatePaise, ')
          ..write('workerRatePaise: $workerRatePaise, ')
          ..write('commissionRatePaise: $commissionRatePaise, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomersTable extends Customers
    with TableInfo<$CustomersTable, Customer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fullNameMeta =
      const VerificationMeta('fullName');
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
      'full_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        fullName,
        phone,
        address,
        notes,
        isActive,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customers';
  @override
  VerificationContext validateIntegrity(Insertable<Customer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(_fullNameMeta,
          fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta));
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Customer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Customer(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      fullName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}full_name'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CustomersTable createAlias(String alias) {
    return $CustomersTable(attachedDatabase, alias);
  }
}

class Customer extends DataClass implements Insertable<Customer> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String fullName;
  final String? phone;
  final String? address;
  final String? notes;
  final bool isActive;
  final int version;
  final String createdAt;
  final String updatedAt;
  const Customer(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.fullName,
      this.phone,
      this.address,
      this.notes,
      required this.isActive,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  CustomersCompanion toCompanion(bool nullToAbsent) {
    return CustomersCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      fullName: Value(fullName),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      isActive: Value(isActive),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Customer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Customer(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      fullName: serializer.fromJson<String>(json['fullName']),
      phone: serializer.fromJson<String?>(json['phone']),
      address: serializer.fromJson<String?>(json['address']),
      notes: serializer.fromJson<String?>(json['notes']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'fullName': serializer.toJson<String>(fullName),
      'phone': serializer.toJson<String?>(phone),
      'address': serializer.toJson<String?>(address),
      'notes': serializer.toJson<String?>(notes),
      'isActive': serializer.toJson<bool>(isActive),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Customer copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? fullName,
          Value<String?> phone = const Value.absent(),
          Value<String?> address = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          bool? isActive,
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      Customer(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        fullName: fullName ?? this.fullName,
        phone: phone.present ? phone.value : this.phone,
        address: address.present ? address.value : this.address,
        notes: notes.present ? notes.value : this.notes,
        isActive: isActive ?? this.isActive,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Customer copyWithCompanion(CustomersCompanion data) {
    return Customer(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      notes: data.notes.present ? data.notes.value : this.notes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Customer(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      fullName,
      phone,
      address,
      notes,
      isActive,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Customer &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.fullName == this.fullName &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.notes == this.notes &&
          other.isActive == this.isActive &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CustomersCompanion extends UpdateCompanion<Customer> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> fullName;
  final Value<String?> phone;
  final Value<String?> address;
  final Value<String?> notes;
  final Value<bool> isActive;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const CustomersCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomersCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String fullName,
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        fullName = Value(fullName),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Customer> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? fullName,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? notes,
    Expression<bool>? isActive,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (fullName != null) 'full_name': fullName,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (notes != null) 'notes': notes,
      if (isActive != null) 'is_active': isActive,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomersCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? fullName,
      Value<String?>? phone,
      Value<String?>? address,
      Value<String?>? notes,
      Value<bool>? isActive,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return CustomersCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomersCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkSitesTable extends WorkSites
    with TableInfo<$WorkSitesTable, WorkSite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkSitesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES customers (id)'));
  static const VerificationMeta _siteNameMeta =
      const VerificationMeta('siteName');
  @override
  late final GeneratedColumn<String> siteName = GeneratedColumn<String>(
      'site_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
      'start_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
      'end_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _overrideCustomerRatePaiseMeta =
      const VerificationMeta('overrideCustomerRatePaise');
  @override
  late final GeneratedColumn<int> overrideCustomerRatePaise =
      GeneratedColumn<int>('override_customer_rate_paise', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        customerId,
        siteName,
        address,
        startDate,
        endDate,
        status,
        overrideCustomerRatePaise,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'work_sites';
  @override
  VerificationContext validateIntegrity(Insertable<WorkSite> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('site_name')) {
      context.handle(_siteNameMeta,
          siteName.isAcceptableOrUnknown(data['site_name']!, _siteNameMeta));
    } else if (isInserting) {
      context.missing(_siteNameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('override_customer_rate_paise')) {
      context.handle(
          _overrideCustomerRatePaiseMeta,
          overrideCustomerRatePaise.isAcceptableOrUnknown(
              data['override_customer_rate_paise']!,
              _overrideCustomerRatePaiseMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkSite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkSite(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id'])!,
      siteName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}site_name'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}end_date']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      overrideCustomerRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}override_customer_rate_paise']),
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WorkSitesTable createAlias(String alias) {
    return $WorkSitesTable(attachedDatabase, alias);
  }
}

class WorkSite extends DataClass implements Insertable<WorkSite> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String customerId;
  final String siteName;
  final String? address;
  final String startDate;
  final String? endDate;
  final String status;
  final int? overrideCustomerRatePaise;
  final int version;
  final String createdAt;
  final String updatedAt;
  const WorkSite(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.customerId,
      required this.siteName,
      this.address,
      required this.startDate,
      this.endDate,
      required this.status,
      this.overrideCustomerRatePaise,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['customer_id'] = Variable<String>(customerId);
    map['site_name'] = Variable<String>(siteName);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    map['start_date'] = Variable<String>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<String>(endDate);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || overrideCustomerRatePaise != null) {
      map['override_customer_rate_paise'] =
          Variable<int>(overrideCustomerRatePaise);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  WorkSitesCompanion toCompanion(bool nullToAbsent) {
    return WorkSitesCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      customerId: Value(customerId),
      siteName: Value(siteName),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      status: Value(status),
      overrideCustomerRatePaise:
          overrideCustomerRatePaise == null && nullToAbsent
              ? const Value.absent()
              : Value(overrideCustomerRatePaise),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkSite.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkSite(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      customerId: serializer.fromJson<String>(json['customerId']),
      siteName: serializer.fromJson<String>(json['siteName']),
      address: serializer.fromJson<String?>(json['address']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String?>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      overrideCustomerRatePaise:
          serializer.fromJson<int?>(json['overrideCustomerRatePaise']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'customerId': serializer.toJson<String>(customerId),
      'siteName': serializer.toJson<String>(siteName),
      'address': serializer.toJson<String?>(address),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String?>(endDate),
      'status': serializer.toJson<String>(status),
      'overrideCustomerRatePaise':
          serializer.toJson<int?>(overrideCustomerRatePaise),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  WorkSite copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? customerId,
          String? siteName,
          Value<String?> address = const Value.absent(),
          String? startDate,
          Value<String?> endDate = const Value.absent(),
          String? status,
          Value<int?> overrideCustomerRatePaise = const Value.absent(),
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      WorkSite(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        customerId: customerId ?? this.customerId,
        siteName: siteName ?? this.siteName,
        address: address.present ? address.value : this.address,
        startDate: startDate ?? this.startDate,
        endDate: endDate.present ? endDate.value : this.endDate,
        status: status ?? this.status,
        overrideCustomerRatePaise: overrideCustomerRatePaise.present
            ? overrideCustomerRatePaise.value
            : this.overrideCustomerRatePaise,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WorkSite copyWithCompanion(WorkSitesCompanion data) {
    return WorkSite(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      siteName: data.siteName.present ? data.siteName.value : this.siteName,
      address: data.address.present ? data.address.value : this.address,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      overrideCustomerRatePaise: data.overrideCustomerRatePaise.present
          ? data.overrideCustomerRatePaise.value
          : this.overrideCustomerRatePaise,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkSite(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('customerId: $customerId, ')
          ..write('siteName: $siteName, ')
          ..write('address: $address, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('overrideCustomerRatePaise: $overrideCustomerRatePaise, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      customerId,
      siteName,
      address,
      startDate,
      endDate,
      status,
      overrideCustomerRatePaise,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkSite &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.customerId == this.customerId &&
          other.siteName == this.siteName &&
          other.address == this.address &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.overrideCustomerRatePaise == this.overrideCustomerRatePaise &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkSitesCompanion extends UpdateCompanion<WorkSite> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> customerId;
  final Value<String> siteName;
  final Value<String?> address;
  final Value<String> startDate;
  final Value<String?> endDate;
  final Value<String> status;
  final Value<int?> overrideCustomerRatePaise;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const WorkSitesCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.customerId = const Value.absent(),
    this.siteName = const Value.absent(),
    this.address = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.overrideCustomerRatePaise = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkSitesCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String customerId,
    required String siteName,
    this.address = const Value.absent(),
    required String startDate,
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.overrideCustomerRatePaise = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        customerId = Value(customerId),
        siteName = Value(siteName),
        startDate = Value(startDate),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WorkSite> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? customerId,
    Expression<String>? siteName,
    Expression<String>? address,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? status,
    Expression<int>? overrideCustomerRatePaise,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (customerId != null) 'customer_id': customerId,
      if (siteName != null) 'site_name': siteName,
      if (address != null) 'address': address,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (overrideCustomerRatePaise != null)
        'override_customer_rate_paise': overrideCustomerRatePaise,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkSitesCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? customerId,
      Value<String>? siteName,
      Value<String?>? address,
      Value<String>? startDate,
      Value<String?>? endDate,
      Value<String>? status,
      Value<int?>? overrideCustomerRatePaise,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return WorkSitesCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      customerId: customerId ?? this.customerId,
      siteName: siteName ?? this.siteName,
      address: address ?? this.address,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      overrideCustomerRatePaise:
          overrideCustomerRatePaise ?? this.overrideCustomerRatePaise,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (siteName.present) {
      map['site_name'] = Variable<String>(siteName.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (overrideCustomerRatePaise.present) {
      map['override_customer_rate_paise'] =
          Variable<int>(overrideCustomerRatePaise.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkSitesCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('customerId: $customerId, ')
          ..write('siteName: $siteName, ')
          ..write('address: $address, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('overrideCustomerRatePaise: $overrideCustomerRatePaise, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SiteAssignmentsTable extends SiteAssignments
    with TableInfo<$SiteAssignmentsTable, SiteAssignment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SiteAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workSiteIdMeta =
      const VerificationMeta('workSiteId');
  @override
  late final GeneratedColumn<String> workSiteId = GeneratedColumn<String>(
      'work_site_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES work_sites (id)'));
  static const VerificationMeta _workerIdMeta =
      const VerificationMeta('workerId');
  @override
  late final GeneratedColumn<String> workerId = GeneratedColumn<String>(
      'worker_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES workers (id)'));
  static const VerificationMeta _assignmentDateMeta =
      const VerificationMeta('assignmentDate');
  @override
  late final GeneratedColumn<String> assignmentDate = GeneratedColumn<String>(
      'assignment_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _shiftSlotMeta =
      const VerificationMeta('shiftSlot');
  @override
  late final GeneratedColumn<String> shiftSlot = GeneratedColumn<String>(
      'shift_slot', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _plannedFractionBpMeta =
      const VerificationMeta('plannedFractionBp');
  @override
  late final GeneratedColumn<int> plannedFractionBp = GeneratedColumn<int>(
      'planned_fraction_bp', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _overrideCustomerRatePaiseMeta =
      const VerificationMeta('overrideCustomerRatePaise');
  @override
  late final GeneratedColumn<int> overrideCustomerRatePaise =
      GeneratedColumn<int>('override_customer_rate_paise', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _overrideWorkerRatePaiseMeta =
      const VerificationMeta('overrideWorkerRatePaise');
  @override
  late final GeneratedColumn<int> overrideWorkerRatePaise =
      GeneratedColumn<int>('override_worker_rate_paise', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        workSiteId,
        workerId,
        assignmentDate,
        shiftSlot,
        plannedFractionBp,
        overrideCustomerRatePaise,
        overrideWorkerRatePaise,
        isActive,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'site_assignments';
  @override
  VerificationContext validateIntegrity(Insertable<SiteAssignment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('work_site_id')) {
      context.handle(
          _workSiteIdMeta,
          workSiteId.isAcceptableOrUnknown(
              data['work_site_id']!, _workSiteIdMeta));
    } else if (isInserting) {
      context.missing(_workSiteIdMeta);
    }
    if (data.containsKey('worker_id')) {
      context.handle(_workerIdMeta,
          workerId.isAcceptableOrUnknown(data['worker_id']!, _workerIdMeta));
    } else if (isInserting) {
      context.missing(_workerIdMeta);
    }
    if (data.containsKey('assignment_date')) {
      context.handle(
          _assignmentDateMeta,
          assignmentDate.isAcceptableOrUnknown(
              data['assignment_date']!, _assignmentDateMeta));
    } else if (isInserting) {
      context.missing(_assignmentDateMeta);
    }
    if (data.containsKey('shift_slot')) {
      context.handle(_shiftSlotMeta,
          shiftSlot.isAcceptableOrUnknown(data['shift_slot']!, _shiftSlotMeta));
    } else if (isInserting) {
      context.missing(_shiftSlotMeta);
    }
    if (data.containsKey('planned_fraction_bp')) {
      context.handle(
          _plannedFractionBpMeta,
          plannedFractionBp.isAcceptableOrUnknown(
              data['planned_fraction_bp']!, _plannedFractionBpMeta));
    } else if (isInserting) {
      context.missing(_plannedFractionBpMeta);
    }
    if (data.containsKey('override_customer_rate_paise')) {
      context.handle(
          _overrideCustomerRatePaiseMeta,
          overrideCustomerRatePaise.isAcceptableOrUnknown(
              data['override_customer_rate_paise']!,
              _overrideCustomerRatePaiseMeta));
    }
    if (data.containsKey('override_worker_rate_paise')) {
      context.handle(
          _overrideWorkerRatePaiseMeta,
          overrideWorkerRatePaise.isAcceptableOrUnknown(
              data['override_worker_rate_paise']!,
              _overrideWorkerRatePaiseMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SiteAssignment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SiteAssignment(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      workSiteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}work_site_id'])!,
      workerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_id'])!,
      assignmentDate: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}assignment_date'])!,
      shiftSlot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}shift_slot'])!,
      plannedFractionBp: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}planned_fraction_bp'])!,
      overrideCustomerRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}override_customer_rate_paise']),
      overrideWorkerRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}override_worker_rate_paise']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SiteAssignmentsTable createAlias(String alias) {
    return $SiteAssignmentsTable(attachedDatabase, alias);
  }
}

class SiteAssignment extends DataClass implements Insertable<SiteAssignment> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String workSiteId;
  final String workerId;
  final String assignmentDate;
  final String shiftSlot;
  final int plannedFractionBp;
  final int? overrideCustomerRatePaise;
  final int? overrideWorkerRatePaise;
  final bool isActive;
  final int version;
  final String createdAt;
  final String updatedAt;
  const SiteAssignment(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.workSiteId,
      required this.workerId,
      required this.assignmentDate,
      required this.shiftSlot,
      required this.plannedFractionBp,
      this.overrideCustomerRatePaise,
      this.overrideWorkerRatePaise,
      required this.isActive,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['work_site_id'] = Variable<String>(workSiteId);
    map['worker_id'] = Variable<String>(workerId);
    map['assignment_date'] = Variable<String>(assignmentDate);
    map['shift_slot'] = Variable<String>(shiftSlot);
    map['planned_fraction_bp'] = Variable<int>(plannedFractionBp);
    if (!nullToAbsent || overrideCustomerRatePaise != null) {
      map['override_customer_rate_paise'] =
          Variable<int>(overrideCustomerRatePaise);
    }
    if (!nullToAbsent || overrideWorkerRatePaise != null) {
      map['override_worker_rate_paise'] =
          Variable<int>(overrideWorkerRatePaise);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SiteAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return SiteAssignmentsCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      workSiteId: Value(workSiteId),
      workerId: Value(workerId),
      assignmentDate: Value(assignmentDate),
      shiftSlot: Value(shiftSlot),
      plannedFractionBp: Value(plannedFractionBp),
      overrideCustomerRatePaise:
          overrideCustomerRatePaise == null && nullToAbsent
              ? const Value.absent()
              : Value(overrideCustomerRatePaise),
      overrideWorkerRatePaise: overrideWorkerRatePaise == null && nullToAbsent
          ? const Value.absent()
          : Value(overrideWorkerRatePaise),
      isActive: Value(isActive),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SiteAssignment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SiteAssignment(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      workSiteId: serializer.fromJson<String>(json['workSiteId']),
      workerId: serializer.fromJson<String>(json['workerId']),
      assignmentDate: serializer.fromJson<String>(json['assignmentDate']),
      shiftSlot: serializer.fromJson<String>(json['shiftSlot']),
      plannedFractionBp: serializer.fromJson<int>(json['plannedFractionBp']),
      overrideCustomerRatePaise:
          serializer.fromJson<int?>(json['overrideCustomerRatePaise']),
      overrideWorkerRatePaise:
          serializer.fromJson<int?>(json['overrideWorkerRatePaise']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'workSiteId': serializer.toJson<String>(workSiteId),
      'workerId': serializer.toJson<String>(workerId),
      'assignmentDate': serializer.toJson<String>(assignmentDate),
      'shiftSlot': serializer.toJson<String>(shiftSlot),
      'plannedFractionBp': serializer.toJson<int>(plannedFractionBp),
      'overrideCustomerRatePaise':
          serializer.toJson<int?>(overrideCustomerRatePaise),
      'overrideWorkerRatePaise':
          serializer.toJson<int?>(overrideWorkerRatePaise),
      'isActive': serializer.toJson<bool>(isActive),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SiteAssignment copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? workSiteId,
          String? workerId,
          String? assignmentDate,
          String? shiftSlot,
          int? plannedFractionBp,
          Value<int?> overrideCustomerRatePaise = const Value.absent(),
          Value<int?> overrideWorkerRatePaise = const Value.absent(),
          bool? isActive,
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      SiteAssignment(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        workSiteId: workSiteId ?? this.workSiteId,
        workerId: workerId ?? this.workerId,
        assignmentDate: assignmentDate ?? this.assignmentDate,
        shiftSlot: shiftSlot ?? this.shiftSlot,
        plannedFractionBp: plannedFractionBp ?? this.plannedFractionBp,
        overrideCustomerRatePaise: overrideCustomerRatePaise.present
            ? overrideCustomerRatePaise.value
            : this.overrideCustomerRatePaise,
        overrideWorkerRatePaise: overrideWorkerRatePaise.present
            ? overrideWorkerRatePaise.value
            : this.overrideWorkerRatePaise,
        isActive: isActive ?? this.isActive,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SiteAssignment copyWithCompanion(SiteAssignmentsCompanion data) {
    return SiteAssignment(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      workSiteId:
          data.workSiteId.present ? data.workSiteId.value : this.workSiteId,
      workerId: data.workerId.present ? data.workerId.value : this.workerId,
      assignmentDate: data.assignmentDate.present
          ? data.assignmentDate.value
          : this.assignmentDate,
      shiftSlot: data.shiftSlot.present ? data.shiftSlot.value : this.shiftSlot,
      plannedFractionBp: data.plannedFractionBp.present
          ? data.plannedFractionBp.value
          : this.plannedFractionBp,
      overrideCustomerRatePaise: data.overrideCustomerRatePaise.present
          ? data.overrideCustomerRatePaise.value
          : this.overrideCustomerRatePaise,
      overrideWorkerRatePaise: data.overrideWorkerRatePaise.present
          ? data.overrideWorkerRatePaise.value
          : this.overrideWorkerRatePaise,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SiteAssignment(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workSiteId: $workSiteId, ')
          ..write('workerId: $workerId, ')
          ..write('assignmentDate: $assignmentDate, ')
          ..write('shiftSlot: $shiftSlot, ')
          ..write('plannedFractionBp: $plannedFractionBp, ')
          ..write('overrideCustomerRatePaise: $overrideCustomerRatePaise, ')
          ..write('overrideWorkerRatePaise: $overrideWorkerRatePaise, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      workSiteId,
      workerId,
      assignmentDate,
      shiftSlot,
      plannedFractionBp,
      overrideCustomerRatePaise,
      overrideWorkerRatePaise,
      isActive,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SiteAssignment &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.workSiteId == this.workSiteId &&
          other.workerId == this.workerId &&
          other.assignmentDate == this.assignmentDate &&
          other.shiftSlot == this.shiftSlot &&
          other.plannedFractionBp == this.plannedFractionBp &&
          other.overrideCustomerRatePaise == this.overrideCustomerRatePaise &&
          other.overrideWorkerRatePaise == this.overrideWorkerRatePaise &&
          other.isActive == this.isActive &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SiteAssignmentsCompanion extends UpdateCompanion<SiteAssignment> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> workSiteId;
  final Value<String> workerId;
  final Value<String> assignmentDate;
  final Value<String> shiftSlot;
  final Value<int> plannedFractionBp;
  final Value<int?> overrideCustomerRatePaise;
  final Value<int?> overrideWorkerRatePaise;
  final Value<bool> isActive;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const SiteAssignmentsCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.workSiteId = const Value.absent(),
    this.workerId = const Value.absent(),
    this.assignmentDate = const Value.absent(),
    this.shiftSlot = const Value.absent(),
    this.plannedFractionBp = const Value.absent(),
    this.overrideCustomerRatePaise = const Value.absent(),
    this.overrideWorkerRatePaise = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SiteAssignmentsCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String workSiteId,
    required String workerId,
    required String assignmentDate,
    required String shiftSlot,
    required int plannedFractionBp,
    this.overrideCustomerRatePaise = const Value.absent(),
    this.overrideWorkerRatePaise = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        workSiteId = Value(workSiteId),
        workerId = Value(workerId),
        assignmentDate = Value(assignmentDate),
        shiftSlot = Value(shiftSlot),
        plannedFractionBp = Value(plannedFractionBp),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<SiteAssignment> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? workSiteId,
    Expression<String>? workerId,
    Expression<String>? assignmentDate,
    Expression<String>? shiftSlot,
    Expression<int>? plannedFractionBp,
    Expression<int>? overrideCustomerRatePaise,
    Expression<int>? overrideWorkerRatePaise,
    Expression<bool>? isActive,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (workSiteId != null) 'work_site_id': workSiteId,
      if (workerId != null) 'worker_id': workerId,
      if (assignmentDate != null) 'assignment_date': assignmentDate,
      if (shiftSlot != null) 'shift_slot': shiftSlot,
      if (plannedFractionBp != null) 'planned_fraction_bp': plannedFractionBp,
      if (overrideCustomerRatePaise != null)
        'override_customer_rate_paise': overrideCustomerRatePaise,
      if (overrideWorkerRatePaise != null)
        'override_worker_rate_paise': overrideWorkerRatePaise,
      if (isActive != null) 'is_active': isActive,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SiteAssignmentsCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? workSiteId,
      Value<String>? workerId,
      Value<String>? assignmentDate,
      Value<String>? shiftSlot,
      Value<int>? plannedFractionBp,
      Value<int?>? overrideCustomerRatePaise,
      Value<int?>? overrideWorkerRatePaise,
      Value<bool>? isActive,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return SiteAssignmentsCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      workSiteId: workSiteId ?? this.workSiteId,
      workerId: workerId ?? this.workerId,
      assignmentDate: assignmentDate ?? this.assignmentDate,
      shiftSlot: shiftSlot ?? this.shiftSlot,
      plannedFractionBp: plannedFractionBp ?? this.plannedFractionBp,
      overrideCustomerRatePaise:
          overrideCustomerRatePaise ?? this.overrideCustomerRatePaise,
      overrideWorkerRatePaise:
          overrideWorkerRatePaise ?? this.overrideWorkerRatePaise,
      isActive: isActive ?? this.isActive,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (workSiteId.present) {
      map['work_site_id'] = Variable<String>(workSiteId.value);
    }
    if (workerId.present) {
      map['worker_id'] = Variable<String>(workerId.value);
    }
    if (assignmentDate.present) {
      map['assignment_date'] = Variable<String>(assignmentDate.value);
    }
    if (shiftSlot.present) {
      map['shift_slot'] = Variable<String>(shiftSlot.value);
    }
    if (plannedFractionBp.present) {
      map['planned_fraction_bp'] = Variable<int>(plannedFractionBp.value);
    }
    if (overrideCustomerRatePaise.present) {
      map['override_customer_rate_paise'] =
          Variable<int>(overrideCustomerRatePaise.value);
    }
    if (overrideWorkerRatePaise.present) {
      map['override_worker_rate_paise'] =
          Variable<int>(overrideWorkerRatePaise.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SiteAssignmentsCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workSiteId: $workSiteId, ')
          ..write('workerId: $workerId, ')
          ..write('assignmentDate: $assignmentDate, ')
          ..write('shiftSlot: $shiftSlot, ')
          ..write('plannedFractionBp: $plannedFractionBp, ')
          ..write('overrideCustomerRatePaise: $overrideCustomerRatePaise, ')
          ..write('overrideWorkerRatePaise: $overrideWorkerRatePaise, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttendanceRecordsTable extends AttendanceRecords
    with TableInfo<$AttendanceRecordsTable, AttendanceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendanceRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workerIdMeta =
      const VerificationMeta('workerId');
  @override
  late final GeneratedColumn<String> workerId = GeneratedColumn<String>(
      'worker_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES workers (id)'));
  static const VerificationMeta _workDateMeta =
      const VerificationMeta('workDate');
  @override
  late final GeneratedColumn<String> workDate = GeneratedColumn<String>(
      'work_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dayStatusMeta =
      const VerificationMeta('dayStatus');
  @override
  late final GeneratedColumn<String> dayStatus = GeneratedColumn<String>(
      'day_status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalFractionBpMeta =
      const VerificationMeta('totalFractionBp');
  @override
  late final GeneratedColumn<int> totalFractionBp = GeneratedColumn<int>(
      'total_fraction_bp', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalCustomerChargePaiseMeta =
      const VerificationMeta('totalCustomerChargePaise');
  @override
  late final GeneratedColumn<int> totalCustomerChargePaise =
      GeneratedColumn<int>('total_customer_charge_paise', aliasedName, false,
          type: DriftSqlType.int,
          requiredDuringInsert: false,
          defaultValue: const Constant(0));
  static const VerificationMeta _totalWorkerEarningPaiseMeta =
      const VerificationMeta('totalWorkerEarningPaise');
  @override
  late final GeneratedColumn<int> totalWorkerEarningPaise =
      GeneratedColumn<int>('total_worker_earning_paise', aliasedName, false,
          type: DriftSqlType.int,
          requiredDuringInsert: false,
          defaultValue: const Constant(0));
  static const VerificationMeta _totalCommissionPaiseMeta =
      const VerificationMeta('totalCommissionPaise');
  @override
  late final GeneratedColumn<int> totalCommissionPaise = GeneratedColumn<int>(
      'total_commission_paise', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isLockedBySettlementMeta =
      const VerificationMeta('isLockedBySettlement');
  @override
  late final GeneratedColumn<bool> isLockedBySettlement = GeneratedColumn<bool>(
      'is_locked_by_settlement', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_locked_by_settlement" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        workerId,
        workDate,
        dayStatus,
        totalFractionBp,
        totalCustomerChargePaise,
        totalWorkerEarningPaise,
        totalCommissionPaise,
        notes,
        isLockedBySettlement,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance_records';
  @override
  VerificationContext validateIntegrity(Insertable<AttendanceRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('worker_id')) {
      context.handle(_workerIdMeta,
          workerId.isAcceptableOrUnknown(data['worker_id']!, _workerIdMeta));
    } else if (isInserting) {
      context.missing(_workerIdMeta);
    }
    if (data.containsKey('work_date')) {
      context.handle(_workDateMeta,
          workDate.isAcceptableOrUnknown(data['work_date']!, _workDateMeta));
    } else if (isInserting) {
      context.missing(_workDateMeta);
    }
    if (data.containsKey('day_status')) {
      context.handle(_dayStatusMeta,
          dayStatus.isAcceptableOrUnknown(data['day_status']!, _dayStatusMeta));
    } else if (isInserting) {
      context.missing(_dayStatusMeta);
    }
    if (data.containsKey('total_fraction_bp')) {
      context.handle(
          _totalFractionBpMeta,
          totalFractionBp.isAcceptableOrUnknown(
              data['total_fraction_bp']!, _totalFractionBpMeta));
    } else if (isInserting) {
      context.missing(_totalFractionBpMeta);
    }
    if (data.containsKey('total_customer_charge_paise')) {
      context.handle(
          _totalCustomerChargePaiseMeta,
          totalCustomerChargePaise.isAcceptableOrUnknown(
              data['total_customer_charge_paise']!,
              _totalCustomerChargePaiseMeta));
    }
    if (data.containsKey('total_worker_earning_paise')) {
      context.handle(
          _totalWorkerEarningPaiseMeta,
          totalWorkerEarningPaise.isAcceptableOrUnknown(
              data['total_worker_earning_paise']!,
              _totalWorkerEarningPaiseMeta));
    }
    if (data.containsKey('total_commission_paise')) {
      context.handle(
          _totalCommissionPaiseMeta,
          totalCommissionPaise.isAcceptableOrUnknown(
              data['total_commission_paise']!, _totalCommissionPaiseMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('is_locked_by_settlement')) {
      context.handle(
          _isLockedBySettlementMeta,
          isLockedBySettlement.isAcceptableOrUnknown(
              data['is_locked_by_settlement']!, _isLockedBySettlementMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttendanceRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceRecord(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      workerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_id'])!,
      workDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}work_date'])!,
      dayStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}day_status'])!,
      totalFractionBp: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_fraction_bp'])!,
      totalCustomerChargePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}total_customer_charge_paise'])!,
      totalWorkerEarningPaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}total_worker_earning_paise'])!,
      totalCommissionPaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_commission_paise'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      isLockedBySettlement: attachedDatabase.typeMapping.read(DriftSqlType.bool,
          data['${effectivePrefix}is_locked_by_settlement'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $AttendanceRecordsTable createAlias(String alias) {
    return $AttendanceRecordsTable(attachedDatabase, alias);
  }
}

class AttendanceRecord extends DataClass
    implements Insertable<AttendanceRecord> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String workerId;
  final String workDate;
  final String dayStatus;
  final int totalFractionBp;
  final int totalCustomerChargePaise;
  final int totalWorkerEarningPaise;
  final int totalCommissionPaise;
  final String? notes;
  final bool isLockedBySettlement;
  final int version;
  final String createdAt;
  final String updatedAt;
  const AttendanceRecord(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.workerId,
      required this.workDate,
      required this.dayStatus,
      required this.totalFractionBp,
      required this.totalCustomerChargePaise,
      required this.totalWorkerEarningPaise,
      required this.totalCommissionPaise,
      this.notes,
      required this.isLockedBySettlement,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['worker_id'] = Variable<String>(workerId);
    map['work_date'] = Variable<String>(workDate);
    map['day_status'] = Variable<String>(dayStatus);
    map['total_fraction_bp'] = Variable<int>(totalFractionBp);
    map['total_customer_charge_paise'] =
        Variable<int>(totalCustomerChargePaise);
    map['total_worker_earning_paise'] = Variable<int>(totalWorkerEarningPaise);
    map['total_commission_paise'] = Variable<int>(totalCommissionPaise);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_locked_by_settlement'] = Variable<bool>(isLockedBySettlement);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AttendanceRecordsCompanion toCompanion(bool nullToAbsent) {
    return AttendanceRecordsCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      workerId: Value(workerId),
      workDate: Value(workDate),
      dayStatus: Value(dayStatus),
      totalFractionBp: Value(totalFractionBp),
      totalCustomerChargePaise: Value(totalCustomerChargePaise),
      totalWorkerEarningPaise: Value(totalWorkerEarningPaise),
      totalCommissionPaise: Value(totalCommissionPaise),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      isLockedBySettlement: Value(isLockedBySettlement),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AttendanceRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceRecord(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      workerId: serializer.fromJson<String>(json['workerId']),
      workDate: serializer.fromJson<String>(json['workDate']),
      dayStatus: serializer.fromJson<String>(json['dayStatus']),
      totalFractionBp: serializer.fromJson<int>(json['totalFractionBp']),
      totalCustomerChargePaise:
          serializer.fromJson<int>(json['totalCustomerChargePaise']),
      totalWorkerEarningPaise:
          serializer.fromJson<int>(json['totalWorkerEarningPaise']),
      totalCommissionPaise:
          serializer.fromJson<int>(json['totalCommissionPaise']),
      notes: serializer.fromJson<String?>(json['notes']),
      isLockedBySettlement:
          serializer.fromJson<bool>(json['isLockedBySettlement']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'workerId': serializer.toJson<String>(workerId),
      'workDate': serializer.toJson<String>(workDate),
      'dayStatus': serializer.toJson<String>(dayStatus),
      'totalFractionBp': serializer.toJson<int>(totalFractionBp),
      'totalCustomerChargePaise':
          serializer.toJson<int>(totalCustomerChargePaise),
      'totalWorkerEarningPaise':
          serializer.toJson<int>(totalWorkerEarningPaise),
      'totalCommissionPaise': serializer.toJson<int>(totalCommissionPaise),
      'notes': serializer.toJson<String?>(notes),
      'isLockedBySettlement': serializer.toJson<bool>(isLockedBySettlement),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AttendanceRecord copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? workerId,
          String? workDate,
          String? dayStatus,
          int? totalFractionBp,
          int? totalCustomerChargePaise,
          int? totalWorkerEarningPaise,
          int? totalCommissionPaise,
          Value<String?> notes = const Value.absent(),
          bool? isLockedBySettlement,
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      AttendanceRecord(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        workerId: workerId ?? this.workerId,
        workDate: workDate ?? this.workDate,
        dayStatus: dayStatus ?? this.dayStatus,
        totalFractionBp: totalFractionBp ?? this.totalFractionBp,
        totalCustomerChargePaise:
            totalCustomerChargePaise ?? this.totalCustomerChargePaise,
        totalWorkerEarningPaise:
            totalWorkerEarningPaise ?? this.totalWorkerEarningPaise,
        totalCommissionPaise: totalCommissionPaise ?? this.totalCommissionPaise,
        notes: notes.present ? notes.value : this.notes,
        isLockedBySettlement: isLockedBySettlement ?? this.isLockedBySettlement,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AttendanceRecord copyWithCompanion(AttendanceRecordsCompanion data) {
    return AttendanceRecord(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      workerId: data.workerId.present ? data.workerId.value : this.workerId,
      workDate: data.workDate.present ? data.workDate.value : this.workDate,
      dayStatus: data.dayStatus.present ? data.dayStatus.value : this.dayStatus,
      totalFractionBp: data.totalFractionBp.present
          ? data.totalFractionBp.value
          : this.totalFractionBp,
      totalCustomerChargePaise: data.totalCustomerChargePaise.present
          ? data.totalCustomerChargePaise.value
          : this.totalCustomerChargePaise,
      totalWorkerEarningPaise: data.totalWorkerEarningPaise.present
          ? data.totalWorkerEarningPaise.value
          : this.totalWorkerEarningPaise,
      totalCommissionPaise: data.totalCommissionPaise.present
          ? data.totalCommissionPaise.value
          : this.totalCommissionPaise,
      notes: data.notes.present ? data.notes.value : this.notes,
      isLockedBySettlement: data.isLockedBySettlement.present
          ? data.isLockedBySettlement.value
          : this.isLockedBySettlement,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceRecord(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('workDate: $workDate, ')
          ..write('dayStatus: $dayStatus, ')
          ..write('totalFractionBp: $totalFractionBp, ')
          ..write('totalCustomerChargePaise: $totalCustomerChargePaise, ')
          ..write('totalWorkerEarningPaise: $totalWorkerEarningPaise, ')
          ..write('totalCommissionPaise: $totalCommissionPaise, ')
          ..write('notes: $notes, ')
          ..write('isLockedBySettlement: $isLockedBySettlement, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      workerId,
      workDate,
      dayStatus,
      totalFractionBp,
      totalCustomerChargePaise,
      totalWorkerEarningPaise,
      totalCommissionPaise,
      notes,
      isLockedBySettlement,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceRecord &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.workerId == this.workerId &&
          other.workDate == this.workDate &&
          other.dayStatus == this.dayStatus &&
          other.totalFractionBp == this.totalFractionBp &&
          other.totalCustomerChargePaise == this.totalCustomerChargePaise &&
          other.totalWorkerEarningPaise == this.totalWorkerEarningPaise &&
          other.totalCommissionPaise == this.totalCommissionPaise &&
          other.notes == this.notes &&
          other.isLockedBySettlement == this.isLockedBySettlement &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AttendanceRecordsCompanion extends UpdateCompanion<AttendanceRecord> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> workerId;
  final Value<String> workDate;
  final Value<String> dayStatus;
  final Value<int> totalFractionBp;
  final Value<int> totalCustomerChargePaise;
  final Value<int> totalWorkerEarningPaise;
  final Value<int> totalCommissionPaise;
  final Value<String?> notes;
  final Value<bool> isLockedBySettlement;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AttendanceRecordsCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.workerId = const Value.absent(),
    this.workDate = const Value.absent(),
    this.dayStatus = const Value.absent(),
    this.totalFractionBp = const Value.absent(),
    this.totalCustomerChargePaise = const Value.absent(),
    this.totalWorkerEarningPaise = const Value.absent(),
    this.totalCommissionPaise = const Value.absent(),
    this.notes = const Value.absent(),
    this.isLockedBySettlement = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttendanceRecordsCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String workerId,
    required String workDate,
    required String dayStatus,
    required int totalFractionBp,
    this.totalCustomerChargePaise = const Value.absent(),
    this.totalWorkerEarningPaise = const Value.absent(),
    this.totalCommissionPaise = const Value.absent(),
    this.notes = const Value.absent(),
    this.isLockedBySettlement = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        workerId = Value(workerId),
        workDate = Value(workDate),
        dayStatus = Value(dayStatus),
        totalFractionBp = Value(totalFractionBp),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<AttendanceRecord> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? workerId,
    Expression<String>? workDate,
    Expression<String>? dayStatus,
    Expression<int>? totalFractionBp,
    Expression<int>? totalCustomerChargePaise,
    Expression<int>? totalWorkerEarningPaise,
    Expression<int>? totalCommissionPaise,
    Expression<String>? notes,
    Expression<bool>? isLockedBySettlement,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (workerId != null) 'worker_id': workerId,
      if (workDate != null) 'work_date': workDate,
      if (dayStatus != null) 'day_status': dayStatus,
      if (totalFractionBp != null) 'total_fraction_bp': totalFractionBp,
      if (totalCustomerChargePaise != null)
        'total_customer_charge_paise': totalCustomerChargePaise,
      if (totalWorkerEarningPaise != null)
        'total_worker_earning_paise': totalWorkerEarningPaise,
      if (totalCommissionPaise != null)
        'total_commission_paise': totalCommissionPaise,
      if (notes != null) 'notes': notes,
      if (isLockedBySettlement != null)
        'is_locked_by_settlement': isLockedBySettlement,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttendanceRecordsCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? workerId,
      Value<String>? workDate,
      Value<String>? dayStatus,
      Value<int>? totalFractionBp,
      Value<int>? totalCustomerChargePaise,
      Value<int>? totalWorkerEarningPaise,
      Value<int>? totalCommissionPaise,
      Value<String?>? notes,
      Value<bool>? isLockedBySettlement,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return AttendanceRecordsCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      workerId: workerId ?? this.workerId,
      workDate: workDate ?? this.workDate,
      dayStatus: dayStatus ?? this.dayStatus,
      totalFractionBp: totalFractionBp ?? this.totalFractionBp,
      totalCustomerChargePaise:
          totalCustomerChargePaise ?? this.totalCustomerChargePaise,
      totalWorkerEarningPaise:
          totalWorkerEarningPaise ?? this.totalWorkerEarningPaise,
      totalCommissionPaise: totalCommissionPaise ?? this.totalCommissionPaise,
      notes: notes ?? this.notes,
      isLockedBySettlement: isLockedBySettlement ?? this.isLockedBySettlement,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (workerId.present) {
      map['worker_id'] = Variable<String>(workerId.value);
    }
    if (workDate.present) {
      map['work_date'] = Variable<String>(workDate.value);
    }
    if (dayStatus.present) {
      map['day_status'] = Variable<String>(dayStatus.value);
    }
    if (totalFractionBp.present) {
      map['total_fraction_bp'] = Variable<int>(totalFractionBp.value);
    }
    if (totalCustomerChargePaise.present) {
      map['total_customer_charge_paise'] =
          Variable<int>(totalCustomerChargePaise.value);
    }
    if (totalWorkerEarningPaise.present) {
      map['total_worker_earning_paise'] =
          Variable<int>(totalWorkerEarningPaise.value);
    }
    if (totalCommissionPaise.present) {
      map['total_commission_paise'] = Variable<int>(totalCommissionPaise.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isLockedBySettlement.present) {
      map['is_locked_by_settlement'] =
          Variable<bool>(isLockedBySettlement.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceRecordsCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('workDate: $workDate, ')
          ..write('dayStatus: $dayStatus, ')
          ..write('totalFractionBp: $totalFractionBp, ')
          ..write('totalCustomerChargePaise: $totalCustomerChargePaise, ')
          ..write('totalWorkerEarningPaise: $totalWorkerEarningPaise, ')
          ..write('totalCommissionPaise: $totalCommissionPaise, ')
          ..write('notes: $notes, ')
          ..write('isLockedBySettlement: $isLockedBySettlement, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttendanceAllocationsTable extends AttendanceAllocations
    with TableInfo<$AttendanceAllocationsTable, AttendanceAllocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendanceAllocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _attendanceRecordIdMeta =
      const VerificationMeta('attendanceRecordId');
  @override
  late final GeneratedColumn<String> attendanceRecordId =
      GeneratedColumn<String>('attendance_record_id', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES attendance_records (id)'));
  static const VerificationMeta _workSiteIdMeta =
      const VerificationMeta('workSiteId');
  @override
  late final GeneratedColumn<String> workSiteId = GeneratedColumn<String>(
      'work_site_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES work_sites (id)'));
  static const VerificationMeta _siteAssignmentIdMeta =
      const VerificationMeta('siteAssignmentId');
  @override
  late final GeneratedColumn<String> siteAssignmentId = GeneratedColumn<String>(
      'site_assignment_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES site_assignments (id)'));
  static const VerificationMeta _workerIdMeta =
      const VerificationMeta('workerId');
  @override
  late final GeneratedColumn<String> workerId = GeneratedColumn<String>(
      'worker_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES workers (id)'));
  static const VerificationMeta _workDateMeta =
      const VerificationMeta('workDate');
  @override
  late final GeneratedColumn<String> workDate = GeneratedColumn<String>(
      'work_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _shiftSlotMeta =
      const VerificationMeta('shiftSlot');
  @override
  late final GeneratedColumn<String> shiftSlot = GeneratedColumn<String>(
      'shift_slot', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workFractionBpMeta =
      const VerificationMeta('workFractionBp');
  @override
  late final GeneratedColumn<int> workFractionBp = GeneratedColumn<int>(
      'work_fraction_bp', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _customerRatePaiseMeta =
      const VerificationMeta('customerRatePaise');
  @override
  late final GeneratedColumn<int> customerRatePaise = GeneratedColumn<int>(
      'customer_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _workerRatePaiseMeta =
      const VerificationMeta('workerRatePaise');
  @override
  late final GeneratedColumn<int> workerRatePaise = GeneratedColumn<int>(
      'worker_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _commissionRatePaiseMeta =
      const VerificationMeta('commissionRatePaise');
  @override
  late final GeneratedColumn<int> commissionRatePaise = GeneratedColumn<int>(
      'commission_rate_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _halfDayMethodSnapshotMeta =
      const VerificationMeta('halfDayMethodSnapshot');
  @override
  late final GeneratedColumn<String> halfDayMethodSnapshot =
      GeneratedColumn<String>('half_day_method_snapshot', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerChargePaiseMeta =
      const VerificationMeta('customerChargePaise');
  @override
  late final GeneratedColumn<int> customerChargePaise = GeneratedColumn<int>(
      'customer_charge_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _workerEarningPaiseMeta =
      const VerificationMeta('workerEarningPaise');
  @override
  late final GeneratedColumn<int> workerEarningPaise = GeneratedColumn<int>(
      'worker_earning_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _commissionPaiseMeta =
      const VerificationMeta('commissionPaise');
  @override
  late final GeneratedColumn<int> commissionPaise = GeneratedColumn<int>(
      'commission_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        attendanceRecordId,
        workSiteId,
        siteAssignmentId,
        workerId,
        workDate,
        shiftSlot,
        status,
        workFractionBp,
        customerRatePaise,
        workerRatePaise,
        commissionRatePaise,
        halfDayMethodSnapshot,
        customerChargePaise,
        workerEarningPaise,
        commissionPaise,
        isActive,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance_allocations';
  @override
  VerificationContext validateIntegrity(
      Insertable<AttendanceAllocation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('attendance_record_id')) {
      context.handle(
          _attendanceRecordIdMeta,
          attendanceRecordId.isAcceptableOrUnknown(
              data['attendance_record_id']!, _attendanceRecordIdMeta));
    } else if (isInserting) {
      context.missing(_attendanceRecordIdMeta);
    }
    if (data.containsKey('work_site_id')) {
      context.handle(
          _workSiteIdMeta,
          workSiteId.isAcceptableOrUnknown(
              data['work_site_id']!, _workSiteIdMeta));
    } else if (isInserting) {
      context.missing(_workSiteIdMeta);
    }
    if (data.containsKey('site_assignment_id')) {
      context.handle(
          _siteAssignmentIdMeta,
          siteAssignmentId.isAcceptableOrUnknown(
              data['site_assignment_id']!, _siteAssignmentIdMeta));
    }
    if (data.containsKey('worker_id')) {
      context.handle(_workerIdMeta,
          workerId.isAcceptableOrUnknown(data['worker_id']!, _workerIdMeta));
    } else if (isInserting) {
      context.missing(_workerIdMeta);
    }
    if (data.containsKey('work_date')) {
      context.handle(_workDateMeta,
          workDate.isAcceptableOrUnknown(data['work_date']!, _workDateMeta));
    } else if (isInserting) {
      context.missing(_workDateMeta);
    }
    if (data.containsKey('shift_slot')) {
      context.handle(_shiftSlotMeta,
          shiftSlot.isAcceptableOrUnknown(data['shift_slot']!, _shiftSlotMeta));
    } else if (isInserting) {
      context.missing(_shiftSlotMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('work_fraction_bp')) {
      context.handle(
          _workFractionBpMeta,
          workFractionBp.isAcceptableOrUnknown(
              data['work_fraction_bp']!, _workFractionBpMeta));
    } else if (isInserting) {
      context.missing(_workFractionBpMeta);
    }
    if (data.containsKey('customer_rate_paise')) {
      context.handle(
          _customerRatePaiseMeta,
          customerRatePaise.isAcceptableOrUnknown(
              data['customer_rate_paise']!, _customerRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_customerRatePaiseMeta);
    }
    if (data.containsKey('worker_rate_paise')) {
      context.handle(
          _workerRatePaiseMeta,
          workerRatePaise.isAcceptableOrUnknown(
              data['worker_rate_paise']!, _workerRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_workerRatePaiseMeta);
    }
    if (data.containsKey('commission_rate_paise')) {
      context.handle(
          _commissionRatePaiseMeta,
          commissionRatePaise.isAcceptableOrUnknown(
              data['commission_rate_paise']!, _commissionRatePaiseMeta));
    } else if (isInserting) {
      context.missing(_commissionRatePaiseMeta);
    }
    if (data.containsKey('half_day_method_snapshot')) {
      context.handle(
          _halfDayMethodSnapshotMeta,
          halfDayMethodSnapshot.isAcceptableOrUnknown(
              data['half_day_method_snapshot']!, _halfDayMethodSnapshotMeta));
    } else if (isInserting) {
      context.missing(_halfDayMethodSnapshotMeta);
    }
    if (data.containsKey('customer_charge_paise')) {
      context.handle(
          _customerChargePaiseMeta,
          customerChargePaise.isAcceptableOrUnknown(
              data['customer_charge_paise']!, _customerChargePaiseMeta));
    } else if (isInserting) {
      context.missing(_customerChargePaiseMeta);
    }
    if (data.containsKey('worker_earning_paise')) {
      context.handle(
          _workerEarningPaiseMeta,
          workerEarningPaise.isAcceptableOrUnknown(
              data['worker_earning_paise']!, _workerEarningPaiseMeta));
    } else if (isInserting) {
      context.missing(_workerEarningPaiseMeta);
    }
    if (data.containsKey('commission_paise')) {
      context.handle(
          _commissionPaiseMeta,
          commissionPaise.isAcceptableOrUnknown(
              data['commission_paise']!, _commissionPaiseMeta));
    } else if (isInserting) {
      context.missing(_commissionPaiseMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttendanceAllocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceAllocation(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      attendanceRecordId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}attendance_record_id'])!,
      workSiteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}work_site_id'])!,
      siteAssignmentId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}site_assignment_id']),
      workerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_id'])!,
      workDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}work_date'])!,
      shiftSlot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}shift_slot'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      workFractionBp: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}work_fraction_bp'])!,
      customerRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}customer_rate_paise'])!,
      workerRatePaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}worker_rate_paise'])!,
      commissionRatePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}commission_rate_paise'])!,
      halfDayMethodSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}half_day_method_snapshot'])!,
      customerChargePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}customer_charge_paise'])!,
      workerEarningPaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}worker_earning_paise'])!,
      commissionPaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}commission_paise'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $AttendanceAllocationsTable createAlias(String alias) {
    return $AttendanceAllocationsTable(attachedDatabase, alias);
  }
}

class AttendanceAllocation extends DataClass
    implements Insertable<AttendanceAllocation> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String attendanceRecordId;
  final String workSiteId;
  final String? siteAssignmentId;
  final String workerId;
  final String workDate;
  final String shiftSlot;
  final String status;
  final int workFractionBp;
  final int customerRatePaise;
  final int workerRatePaise;
  final int commissionRatePaise;
  final String halfDayMethodSnapshot;
  final int customerChargePaise;
  final int workerEarningPaise;
  final int commissionPaise;
  final bool isActive;
  final int version;
  final String createdAt;
  final String updatedAt;
  const AttendanceAllocation(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.attendanceRecordId,
      required this.workSiteId,
      this.siteAssignmentId,
      required this.workerId,
      required this.workDate,
      required this.shiftSlot,
      required this.status,
      required this.workFractionBp,
      required this.customerRatePaise,
      required this.workerRatePaise,
      required this.commissionRatePaise,
      required this.halfDayMethodSnapshot,
      required this.customerChargePaise,
      required this.workerEarningPaise,
      required this.commissionPaise,
      required this.isActive,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['attendance_record_id'] = Variable<String>(attendanceRecordId);
    map['work_site_id'] = Variable<String>(workSiteId);
    if (!nullToAbsent || siteAssignmentId != null) {
      map['site_assignment_id'] = Variable<String>(siteAssignmentId);
    }
    map['worker_id'] = Variable<String>(workerId);
    map['work_date'] = Variable<String>(workDate);
    map['shift_slot'] = Variable<String>(shiftSlot);
    map['status'] = Variable<String>(status);
    map['work_fraction_bp'] = Variable<int>(workFractionBp);
    map['customer_rate_paise'] = Variable<int>(customerRatePaise);
    map['worker_rate_paise'] = Variable<int>(workerRatePaise);
    map['commission_rate_paise'] = Variable<int>(commissionRatePaise);
    map['half_day_method_snapshot'] = Variable<String>(halfDayMethodSnapshot);
    map['customer_charge_paise'] = Variable<int>(customerChargePaise);
    map['worker_earning_paise'] = Variable<int>(workerEarningPaise);
    map['commission_paise'] = Variable<int>(commissionPaise);
    map['is_active'] = Variable<bool>(isActive);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AttendanceAllocationsCompanion toCompanion(bool nullToAbsent) {
    return AttendanceAllocationsCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      attendanceRecordId: Value(attendanceRecordId),
      workSiteId: Value(workSiteId),
      siteAssignmentId: siteAssignmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(siteAssignmentId),
      workerId: Value(workerId),
      workDate: Value(workDate),
      shiftSlot: Value(shiftSlot),
      status: Value(status),
      workFractionBp: Value(workFractionBp),
      customerRatePaise: Value(customerRatePaise),
      workerRatePaise: Value(workerRatePaise),
      commissionRatePaise: Value(commissionRatePaise),
      halfDayMethodSnapshot: Value(halfDayMethodSnapshot),
      customerChargePaise: Value(customerChargePaise),
      workerEarningPaise: Value(workerEarningPaise),
      commissionPaise: Value(commissionPaise),
      isActive: Value(isActive),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AttendanceAllocation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceAllocation(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      attendanceRecordId:
          serializer.fromJson<String>(json['attendanceRecordId']),
      workSiteId: serializer.fromJson<String>(json['workSiteId']),
      siteAssignmentId: serializer.fromJson<String?>(json['siteAssignmentId']),
      workerId: serializer.fromJson<String>(json['workerId']),
      workDate: serializer.fromJson<String>(json['workDate']),
      shiftSlot: serializer.fromJson<String>(json['shiftSlot']),
      status: serializer.fromJson<String>(json['status']),
      workFractionBp: serializer.fromJson<int>(json['workFractionBp']),
      customerRatePaise: serializer.fromJson<int>(json['customerRatePaise']),
      workerRatePaise: serializer.fromJson<int>(json['workerRatePaise']),
      commissionRatePaise:
          serializer.fromJson<int>(json['commissionRatePaise']),
      halfDayMethodSnapshot:
          serializer.fromJson<String>(json['halfDayMethodSnapshot']),
      customerChargePaise:
          serializer.fromJson<int>(json['customerChargePaise']),
      workerEarningPaise: serializer.fromJson<int>(json['workerEarningPaise']),
      commissionPaise: serializer.fromJson<int>(json['commissionPaise']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'attendanceRecordId': serializer.toJson<String>(attendanceRecordId),
      'workSiteId': serializer.toJson<String>(workSiteId),
      'siteAssignmentId': serializer.toJson<String?>(siteAssignmentId),
      'workerId': serializer.toJson<String>(workerId),
      'workDate': serializer.toJson<String>(workDate),
      'shiftSlot': serializer.toJson<String>(shiftSlot),
      'status': serializer.toJson<String>(status),
      'workFractionBp': serializer.toJson<int>(workFractionBp),
      'customerRatePaise': serializer.toJson<int>(customerRatePaise),
      'workerRatePaise': serializer.toJson<int>(workerRatePaise),
      'commissionRatePaise': serializer.toJson<int>(commissionRatePaise),
      'halfDayMethodSnapshot': serializer.toJson<String>(halfDayMethodSnapshot),
      'customerChargePaise': serializer.toJson<int>(customerChargePaise),
      'workerEarningPaise': serializer.toJson<int>(workerEarningPaise),
      'commissionPaise': serializer.toJson<int>(commissionPaise),
      'isActive': serializer.toJson<bool>(isActive),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AttendanceAllocation copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? attendanceRecordId,
          String? workSiteId,
          Value<String?> siteAssignmentId = const Value.absent(),
          String? workerId,
          String? workDate,
          String? shiftSlot,
          String? status,
          int? workFractionBp,
          int? customerRatePaise,
          int? workerRatePaise,
          int? commissionRatePaise,
          String? halfDayMethodSnapshot,
          int? customerChargePaise,
          int? workerEarningPaise,
          int? commissionPaise,
          bool? isActive,
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      AttendanceAllocation(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        attendanceRecordId: attendanceRecordId ?? this.attendanceRecordId,
        workSiteId: workSiteId ?? this.workSiteId,
        siteAssignmentId: siteAssignmentId.present
            ? siteAssignmentId.value
            : this.siteAssignmentId,
        workerId: workerId ?? this.workerId,
        workDate: workDate ?? this.workDate,
        shiftSlot: shiftSlot ?? this.shiftSlot,
        status: status ?? this.status,
        workFractionBp: workFractionBp ?? this.workFractionBp,
        customerRatePaise: customerRatePaise ?? this.customerRatePaise,
        workerRatePaise: workerRatePaise ?? this.workerRatePaise,
        commissionRatePaise: commissionRatePaise ?? this.commissionRatePaise,
        halfDayMethodSnapshot:
            halfDayMethodSnapshot ?? this.halfDayMethodSnapshot,
        customerChargePaise: customerChargePaise ?? this.customerChargePaise,
        workerEarningPaise: workerEarningPaise ?? this.workerEarningPaise,
        commissionPaise: commissionPaise ?? this.commissionPaise,
        isActive: isActive ?? this.isActive,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AttendanceAllocation copyWithCompanion(AttendanceAllocationsCompanion data) {
    return AttendanceAllocation(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      attendanceRecordId: data.attendanceRecordId.present
          ? data.attendanceRecordId.value
          : this.attendanceRecordId,
      workSiteId:
          data.workSiteId.present ? data.workSiteId.value : this.workSiteId,
      siteAssignmentId: data.siteAssignmentId.present
          ? data.siteAssignmentId.value
          : this.siteAssignmentId,
      workerId: data.workerId.present ? data.workerId.value : this.workerId,
      workDate: data.workDate.present ? data.workDate.value : this.workDate,
      shiftSlot: data.shiftSlot.present ? data.shiftSlot.value : this.shiftSlot,
      status: data.status.present ? data.status.value : this.status,
      workFractionBp: data.workFractionBp.present
          ? data.workFractionBp.value
          : this.workFractionBp,
      customerRatePaise: data.customerRatePaise.present
          ? data.customerRatePaise.value
          : this.customerRatePaise,
      workerRatePaise: data.workerRatePaise.present
          ? data.workerRatePaise.value
          : this.workerRatePaise,
      commissionRatePaise: data.commissionRatePaise.present
          ? data.commissionRatePaise.value
          : this.commissionRatePaise,
      halfDayMethodSnapshot: data.halfDayMethodSnapshot.present
          ? data.halfDayMethodSnapshot.value
          : this.halfDayMethodSnapshot,
      customerChargePaise: data.customerChargePaise.present
          ? data.customerChargePaise.value
          : this.customerChargePaise,
      workerEarningPaise: data.workerEarningPaise.present
          ? data.workerEarningPaise.value
          : this.workerEarningPaise,
      commissionPaise: data.commissionPaise.present
          ? data.commissionPaise.value
          : this.commissionPaise,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceAllocation(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('attendanceRecordId: $attendanceRecordId, ')
          ..write('workSiteId: $workSiteId, ')
          ..write('siteAssignmentId: $siteAssignmentId, ')
          ..write('workerId: $workerId, ')
          ..write('workDate: $workDate, ')
          ..write('shiftSlot: $shiftSlot, ')
          ..write('status: $status, ')
          ..write('workFractionBp: $workFractionBp, ')
          ..write('customerRatePaise: $customerRatePaise, ')
          ..write('workerRatePaise: $workerRatePaise, ')
          ..write('commissionRatePaise: $commissionRatePaise, ')
          ..write('halfDayMethodSnapshot: $halfDayMethodSnapshot, ')
          ..write('customerChargePaise: $customerChargePaise, ')
          ..write('workerEarningPaise: $workerEarningPaise, ')
          ..write('commissionPaise: $commissionPaise, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        attendanceRecordId,
        workSiteId,
        siteAssignmentId,
        workerId,
        workDate,
        shiftSlot,
        status,
        workFractionBp,
        customerRatePaise,
        workerRatePaise,
        commissionRatePaise,
        halfDayMethodSnapshot,
        customerChargePaise,
        workerEarningPaise,
        commissionPaise,
        isActive,
        version,
        createdAt,
        updatedAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceAllocation &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.attendanceRecordId == this.attendanceRecordId &&
          other.workSiteId == this.workSiteId &&
          other.siteAssignmentId == this.siteAssignmentId &&
          other.workerId == this.workerId &&
          other.workDate == this.workDate &&
          other.shiftSlot == this.shiftSlot &&
          other.status == this.status &&
          other.workFractionBp == this.workFractionBp &&
          other.customerRatePaise == this.customerRatePaise &&
          other.workerRatePaise == this.workerRatePaise &&
          other.commissionRatePaise == this.commissionRatePaise &&
          other.halfDayMethodSnapshot == this.halfDayMethodSnapshot &&
          other.customerChargePaise == this.customerChargePaise &&
          other.workerEarningPaise == this.workerEarningPaise &&
          other.commissionPaise == this.commissionPaise &&
          other.isActive == this.isActive &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AttendanceAllocationsCompanion
    extends UpdateCompanion<AttendanceAllocation> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> attendanceRecordId;
  final Value<String> workSiteId;
  final Value<String?> siteAssignmentId;
  final Value<String> workerId;
  final Value<String> workDate;
  final Value<String> shiftSlot;
  final Value<String> status;
  final Value<int> workFractionBp;
  final Value<int> customerRatePaise;
  final Value<int> workerRatePaise;
  final Value<int> commissionRatePaise;
  final Value<String> halfDayMethodSnapshot;
  final Value<int> customerChargePaise;
  final Value<int> workerEarningPaise;
  final Value<int> commissionPaise;
  final Value<bool> isActive;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AttendanceAllocationsCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.attendanceRecordId = const Value.absent(),
    this.workSiteId = const Value.absent(),
    this.siteAssignmentId = const Value.absent(),
    this.workerId = const Value.absent(),
    this.workDate = const Value.absent(),
    this.shiftSlot = const Value.absent(),
    this.status = const Value.absent(),
    this.workFractionBp = const Value.absent(),
    this.customerRatePaise = const Value.absent(),
    this.workerRatePaise = const Value.absent(),
    this.commissionRatePaise = const Value.absent(),
    this.halfDayMethodSnapshot = const Value.absent(),
    this.customerChargePaise = const Value.absent(),
    this.workerEarningPaise = const Value.absent(),
    this.commissionPaise = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttendanceAllocationsCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String attendanceRecordId,
    required String workSiteId,
    this.siteAssignmentId = const Value.absent(),
    required String workerId,
    required String workDate,
    required String shiftSlot,
    required String status,
    required int workFractionBp,
    required int customerRatePaise,
    required int workerRatePaise,
    required int commissionRatePaise,
    required String halfDayMethodSnapshot,
    required int customerChargePaise,
    required int workerEarningPaise,
    required int commissionPaise,
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        attendanceRecordId = Value(attendanceRecordId),
        workSiteId = Value(workSiteId),
        workerId = Value(workerId),
        workDate = Value(workDate),
        shiftSlot = Value(shiftSlot),
        status = Value(status),
        workFractionBp = Value(workFractionBp),
        customerRatePaise = Value(customerRatePaise),
        workerRatePaise = Value(workerRatePaise),
        commissionRatePaise = Value(commissionRatePaise),
        halfDayMethodSnapshot = Value(halfDayMethodSnapshot),
        customerChargePaise = Value(customerChargePaise),
        workerEarningPaise = Value(workerEarningPaise),
        commissionPaise = Value(commissionPaise),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<AttendanceAllocation> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? attendanceRecordId,
    Expression<String>? workSiteId,
    Expression<String>? siteAssignmentId,
    Expression<String>? workerId,
    Expression<String>? workDate,
    Expression<String>? shiftSlot,
    Expression<String>? status,
    Expression<int>? workFractionBp,
    Expression<int>? customerRatePaise,
    Expression<int>? workerRatePaise,
    Expression<int>? commissionRatePaise,
    Expression<String>? halfDayMethodSnapshot,
    Expression<int>? customerChargePaise,
    Expression<int>? workerEarningPaise,
    Expression<int>? commissionPaise,
    Expression<bool>? isActive,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (attendanceRecordId != null)
        'attendance_record_id': attendanceRecordId,
      if (workSiteId != null) 'work_site_id': workSiteId,
      if (siteAssignmentId != null) 'site_assignment_id': siteAssignmentId,
      if (workerId != null) 'worker_id': workerId,
      if (workDate != null) 'work_date': workDate,
      if (shiftSlot != null) 'shift_slot': shiftSlot,
      if (status != null) 'status': status,
      if (workFractionBp != null) 'work_fraction_bp': workFractionBp,
      if (customerRatePaise != null) 'customer_rate_paise': customerRatePaise,
      if (workerRatePaise != null) 'worker_rate_paise': workerRatePaise,
      if (commissionRatePaise != null)
        'commission_rate_paise': commissionRatePaise,
      if (halfDayMethodSnapshot != null)
        'half_day_method_snapshot': halfDayMethodSnapshot,
      if (customerChargePaise != null)
        'customer_charge_paise': customerChargePaise,
      if (workerEarningPaise != null)
        'worker_earning_paise': workerEarningPaise,
      if (commissionPaise != null) 'commission_paise': commissionPaise,
      if (isActive != null) 'is_active': isActive,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttendanceAllocationsCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? attendanceRecordId,
      Value<String>? workSiteId,
      Value<String?>? siteAssignmentId,
      Value<String>? workerId,
      Value<String>? workDate,
      Value<String>? shiftSlot,
      Value<String>? status,
      Value<int>? workFractionBp,
      Value<int>? customerRatePaise,
      Value<int>? workerRatePaise,
      Value<int>? commissionRatePaise,
      Value<String>? halfDayMethodSnapshot,
      Value<int>? customerChargePaise,
      Value<int>? workerEarningPaise,
      Value<int>? commissionPaise,
      Value<bool>? isActive,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return AttendanceAllocationsCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      attendanceRecordId: attendanceRecordId ?? this.attendanceRecordId,
      workSiteId: workSiteId ?? this.workSiteId,
      siteAssignmentId: siteAssignmentId ?? this.siteAssignmentId,
      workerId: workerId ?? this.workerId,
      workDate: workDate ?? this.workDate,
      shiftSlot: shiftSlot ?? this.shiftSlot,
      status: status ?? this.status,
      workFractionBp: workFractionBp ?? this.workFractionBp,
      customerRatePaise: customerRatePaise ?? this.customerRatePaise,
      workerRatePaise: workerRatePaise ?? this.workerRatePaise,
      commissionRatePaise: commissionRatePaise ?? this.commissionRatePaise,
      halfDayMethodSnapshot:
          halfDayMethodSnapshot ?? this.halfDayMethodSnapshot,
      customerChargePaise: customerChargePaise ?? this.customerChargePaise,
      workerEarningPaise: workerEarningPaise ?? this.workerEarningPaise,
      commissionPaise: commissionPaise ?? this.commissionPaise,
      isActive: isActive ?? this.isActive,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (attendanceRecordId.present) {
      map['attendance_record_id'] = Variable<String>(attendanceRecordId.value);
    }
    if (workSiteId.present) {
      map['work_site_id'] = Variable<String>(workSiteId.value);
    }
    if (siteAssignmentId.present) {
      map['site_assignment_id'] = Variable<String>(siteAssignmentId.value);
    }
    if (workerId.present) {
      map['worker_id'] = Variable<String>(workerId.value);
    }
    if (workDate.present) {
      map['work_date'] = Variable<String>(workDate.value);
    }
    if (shiftSlot.present) {
      map['shift_slot'] = Variable<String>(shiftSlot.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (workFractionBp.present) {
      map['work_fraction_bp'] = Variable<int>(workFractionBp.value);
    }
    if (customerRatePaise.present) {
      map['customer_rate_paise'] = Variable<int>(customerRatePaise.value);
    }
    if (workerRatePaise.present) {
      map['worker_rate_paise'] = Variable<int>(workerRatePaise.value);
    }
    if (commissionRatePaise.present) {
      map['commission_rate_paise'] = Variable<int>(commissionRatePaise.value);
    }
    if (halfDayMethodSnapshot.present) {
      map['half_day_method_snapshot'] =
          Variable<String>(halfDayMethodSnapshot.value);
    }
    if (customerChargePaise.present) {
      map['customer_charge_paise'] = Variable<int>(customerChargePaise.value);
    }
    if (workerEarningPaise.present) {
      map['worker_earning_paise'] = Variable<int>(workerEarningPaise.value);
    }
    if (commissionPaise.present) {
      map['commission_paise'] = Variable<int>(commissionPaise.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceAllocationsCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('attendanceRecordId: $attendanceRecordId, ')
          ..write('workSiteId: $workSiteId, ')
          ..write('siteAssignmentId: $siteAssignmentId, ')
          ..write('workerId: $workerId, ')
          ..write('workDate: $workDate, ')
          ..write('shiftSlot: $shiftSlot, ')
          ..write('status: $status, ')
          ..write('workFractionBp: $workFractionBp, ')
          ..write('customerRatePaise: $customerRatePaise, ')
          ..write('workerRatePaise: $workerRatePaise, ')
          ..write('commissionRatePaise: $commissionRatePaise, ')
          ..write('halfDayMethodSnapshot: $halfDayMethodSnapshot, ')
          ..write('customerChargePaise: $customerChargePaise, ')
          ..write('workerEarningPaise: $workerEarningPaise, ')
          ..write('commissionPaise: $commissionPaise, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkerAdvancesTable extends WorkerAdvances
    with TableInfo<$WorkerAdvancesTable, WorkerAdvance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkerAdvancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workerIdMeta =
      const VerificationMeta('workerId');
  @override
  late final GeneratedColumn<String> workerId = GeneratedColumn<String>(
      'worker_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES workers (id)'));
  static const VerificationMeta _clientRequestIdMeta =
      const VerificationMeta('clientRequestId');
  @override
  late final GeneratedColumn<String> clientRequestId = GeneratedColumn<String>(
      'client_request_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _amountPaiseMeta =
      const VerificationMeta('amountPaise');
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
      'amount_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _advanceDateMeta =
      const VerificationMeta('advanceDate');
  @override
  late final GeneratedColumn<String> advanceDate = GeneratedColumn<String>(
      'advance_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentMethodMeta =
      const VerificationMeta('paymentMethod');
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
      'payment_method', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isReversalMeta =
      const VerificationMeta('isReversal');
  @override
  late final GeneratedColumn<bool> isReversal = GeneratedColumn<bool>(
      'is_reversal', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_reversal" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _reversesIdMeta =
      const VerificationMeta('reversesId');
  @override
  late final GeneratedColumn<String> reversesId = GeneratedColumn<String>(
      'reverses_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        workerId,
        clientRequestId,
        amountPaise,
        advanceDate,
        paymentMethod,
        note,
        isReversal,
        reversesId,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'worker_advances';
  @override
  VerificationContext validateIntegrity(Insertable<WorkerAdvance> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('worker_id')) {
      context.handle(_workerIdMeta,
          workerId.isAcceptableOrUnknown(data['worker_id']!, _workerIdMeta));
    } else if (isInserting) {
      context.missing(_workerIdMeta);
    }
    if (data.containsKey('client_request_id')) {
      context.handle(
          _clientRequestIdMeta,
          clientRequestId.isAcceptableOrUnknown(
              data['client_request_id']!, _clientRequestIdMeta));
    } else if (isInserting) {
      context.missing(_clientRequestIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
          _amountPaiseMeta,
          amountPaise.isAcceptableOrUnknown(
              data['amount_paise']!, _amountPaiseMeta));
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('advance_date')) {
      context.handle(
          _advanceDateMeta,
          advanceDate.isAcceptableOrUnknown(
              data['advance_date']!, _advanceDateMeta));
    } else if (isInserting) {
      context.missing(_advanceDateMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
          _paymentMethodMeta,
          paymentMethod.isAcceptableOrUnknown(
              data['payment_method']!, _paymentMethodMeta));
    } else if (isInserting) {
      context.missing(_paymentMethodMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('is_reversal')) {
      context.handle(
          _isReversalMeta,
          isReversal.isAcceptableOrUnknown(
              data['is_reversal']!, _isReversalMeta));
    }
    if (data.containsKey('reverses_id')) {
      context.handle(
          _reversesIdMeta,
          reversesId.isAcceptableOrUnknown(
              data['reverses_id']!, _reversesIdMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkerAdvance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkerAdvance(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      workerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_id'])!,
      clientRequestId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}client_request_id'])!,
      amountPaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_paise'])!,
      advanceDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}advance_date'])!,
      paymentMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_method'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      isReversal: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_reversal'])!,
      reversesId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reverses_id']),
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WorkerAdvancesTable createAlias(String alias) {
    return $WorkerAdvancesTable(attachedDatabase, alias);
  }
}

class WorkerAdvance extends DataClass implements Insertable<WorkerAdvance> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String workerId;
  final String clientRequestId;
  final int amountPaise;
  final String advanceDate;
  final String paymentMethod;
  final String? note;
  final bool isReversal;
  final String? reversesId;
  final int version;
  final String createdAt;
  final String updatedAt;
  const WorkerAdvance(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.workerId,
      required this.clientRequestId,
      required this.amountPaise,
      required this.advanceDate,
      required this.paymentMethod,
      this.note,
      required this.isReversal,
      this.reversesId,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['worker_id'] = Variable<String>(workerId);
    map['client_request_id'] = Variable<String>(clientRequestId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['advance_date'] = Variable<String>(advanceDate);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['is_reversal'] = Variable<bool>(isReversal);
    if (!nullToAbsent || reversesId != null) {
      map['reverses_id'] = Variable<String>(reversesId);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  WorkerAdvancesCompanion toCompanion(bool nullToAbsent) {
    return WorkerAdvancesCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      workerId: Value(workerId),
      clientRequestId: Value(clientRequestId),
      amountPaise: Value(amountPaise),
      advanceDate: Value(advanceDate),
      paymentMethod: Value(paymentMethod),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      isReversal: Value(isReversal),
      reversesId: reversesId == null && nullToAbsent
          ? const Value.absent()
          : Value(reversesId),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkerAdvance.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkerAdvance(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      workerId: serializer.fromJson<String>(json['workerId']),
      clientRequestId: serializer.fromJson<String>(json['clientRequestId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      advanceDate: serializer.fromJson<String>(json['advanceDate']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      note: serializer.fromJson<String?>(json['note']),
      isReversal: serializer.fromJson<bool>(json['isReversal']),
      reversesId: serializer.fromJson<String?>(json['reversesId']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'workerId': serializer.toJson<String>(workerId),
      'clientRequestId': serializer.toJson<String>(clientRequestId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'advanceDate': serializer.toJson<String>(advanceDate),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'note': serializer.toJson<String?>(note),
      'isReversal': serializer.toJson<bool>(isReversal),
      'reversesId': serializer.toJson<String?>(reversesId),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  WorkerAdvance copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? workerId,
          String? clientRequestId,
          int? amountPaise,
          String? advanceDate,
          String? paymentMethod,
          Value<String?> note = const Value.absent(),
          bool? isReversal,
          Value<String?> reversesId = const Value.absent(),
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      WorkerAdvance(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        workerId: workerId ?? this.workerId,
        clientRequestId: clientRequestId ?? this.clientRequestId,
        amountPaise: amountPaise ?? this.amountPaise,
        advanceDate: advanceDate ?? this.advanceDate,
        paymentMethod: paymentMethod ?? this.paymentMethod,
        note: note.present ? note.value : this.note,
        isReversal: isReversal ?? this.isReversal,
        reversesId: reversesId.present ? reversesId.value : this.reversesId,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WorkerAdvance copyWithCompanion(WorkerAdvancesCompanion data) {
    return WorkerAdvance(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      workerId: data.workerId.present ? data.workerId.value : this.workerId,
      clientRequestId: data.clientRequestId.present
          ? data.clientRequestId.value
          : this.clientRequestId,
      amountPaise:
          data.amountPaise.present ? data.amountPaise.value : this.amountPaise,
      advanceDate:
          data.advanceDate.present ? data.advanceDate.value : this.advanceDate,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      note: data.note.present ? data.note.value : this.note,
      isReversal:
          data.isReversal.present ? data.isReversal.value : this.isReversal,
      reversesId:
          data.reversesId.present ? data.reversesId.value : this.reversesId,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkerAdvance(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('clientRequestId: $clientRequestId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('advanceDate: $advanceDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('isReversal: $isReversal, ')
          ..write('reversesId: $reversesId, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      workerId,
      clientRequestId,
      amountPaise,
      advanceDate,
      paymentMethod,
      note,
      isReversal,
      reversesId,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkerAdvance &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.workerId == this.workerId &&
          other.clientRequestId == this.clientRequestId &&
          other.amountPaise == this.amountPaise &&
          other.advanceDate == this.advanceDate &&
          other.paymentMethod == this.paymentMethod &&
          other.note == this.note &&
          other.isReversal == this.isReversal &&
          other.reversesId == this.reversesId &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkerAdvancesCompanion extends UpdateCompanion<WorkerAdvance> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> workerId;
  final Value<String> clientRequestId;
  final Value<int> amountPaise;
  final Value<String> advanceDate;
  final Value<String> paymentMethod;
  final Value<String?> note;
  final Value<bool> isReversal;
  final Value<String?> reversesId;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const WorkerAdvancesCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.workerId = const Value.absent(),
    this.clientRequestId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.advanceDate = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.note = const Value.absent(),
    this.isReversal = const Value.absent(),
    this.reversesId = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkerAdvancesCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String workerId,
    required String clientRequestId,
    required int amountPaise,
    required String advanceDate,
    required String paymentMethod,
    this.note = const Value.absent(),
    this.isReversal = const Value.absent(),
    this.reversesId = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        workerId = Value(workerId),
        clientRequestId = Value(clientRequestId),
        amountPaise = Value(amountPaise),
        advanceDate = Value(advanceDate),
        paymentMethod = Value(paymentMethod),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WorkerAdvance> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? workerId,
    Expression<String>? clientRequestId,
    Expression<int>? amountPaise,
    Expression<String>? advanceDate,
    Expression<String>? paymentMethod,
    Expression<String>? note,
    Expression<bool>? isReversal,
    Expression<String>? reversesId,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (workerId != null) 'worker_id': workerId,
      if (clientRequestId != null) 'client_request_id': clientRequestId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (advanceDate != null) 'advance_date': advanceDate,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (note != null) 'note': note,
      if (isReversal != null) 'is_reversal': isReversal,
      if (reversesId != null) 'reverses_id': reversesId,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkerAdvancesCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? workerId,
      Value<String>? clientRequestId,
      Value<int>? amountPaise,
      Value<String>? advanceDate,
      Value<String>? paymentMethod,
      Value<String?>? note,
      Value<bool>? isReversal,
      Value<String?>? reversesId,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return WorkerAdvancesCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      workerId: workerId ?? this.workerId,
      clientRequestId: clientRequestId ?? this.clientRequestId,
      amountPaise: amountPaise ?? this.amountPaise,
      advanceDate: advanceDate ?? this.advanceDate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      note: note ?? this.note,
      isReversal: isReversal ?? this.isReversal,
      reversesId: reversesId ?? this.reversesId,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (workerId.present) {
      map['worker_id'] = Variable<String>(workerId.value);
    }
    if (clientRequestId.present) {
      map['client_request_id'] = Variable<String>(clientRequestId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (advanceDate.present) {
      map['advance_date'] = Variable<String>(advanceDate.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isReversal.present) {
      map['is_reversal'] = Variable<bool>(isReversal.value);
    }
    if (reversesId.present) {
      map['reverses_id'] = Variable<String>(reversesId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkerAdvancesCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('clientRequestId: $clientRequestId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('advanceDate: $advanceDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('isReversal: $isReversal, ')
          ..write('reversesId: $reversesId, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeeklySettlementsTable extends WeeklySettlements
    with TableInfo<$WeeklySettlementsTable, WeeklySettlement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeeklySettlementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workerIdMeta =
      const VerificationMeta('workerId');
  @override
  late final GeneratedColumn<String> workerId = GeneratedColumn<String>(
      'worker_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES workers (id)'));
  static const VerificationMeta _weekStartDateMeta =
      const VerificationMeta('weekStartDate');
  @override
  late final GeneratedColumn<String> weekStartDate = GeneratedColumn<String>(
      'week_start_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _weekEndDateMeta =
      const VerificationMeta('weekEndDate');
  @override
  late final GeneratedColumn<String> weekEndDate = GeneratedColumn<String>(
      'week_end_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fullDaysCountMeta =
      const VerificationMeta('fullDaysCount');
  @override
  late final GeneratedColumn<int> fullDaysCount = GeneratedColumn<int>(
      'full_days_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _halfDaysCountMeta =
      const VerificationMeta('halfDaysCount');
  @override
  late final GeneratedColumn<int> halfDaysCount = GeneratedColumn<int>(
      'half_days_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _absentDaysCountMeta =
      const VerificationMeta('absentDaysCount');
  @override
  late final GeneratedColumn<int> absentDaysCount = GeneratedColumn<int>(
      'absent_days_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _grossEarningsPaiseMeta =
      const VerificationMeta('grossEarningsPaise');
  @override
  late final GeneratedColumn<int> grossEarningsPaise = GeneratedColumn<int>(
      'gross_earnings_paise', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _advancesAppliedPaiseMeta =
      const VerificationMeta('advancesAppliedPaise');
  @override
  late final GeneratedColumn<int> advancesAppliedPaise = GeneratedColumn<int>(
      'advances_applied_paise', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _previousPaymentsPaiseMeta =
      const VerificationMeta('previousPaymentsPaise');
  @override
  late final GeneratedColumn<int> previousPaymentsPaise = GeneratedColumn<int>(
      'previous_payments_paise', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _paidAmountPaiseMeta =
      const VerificationMeta('paidAmountPaise');
  @override
  late final GeneratedColumn<int> paidAmountPaise = GeneratedColumn<int>(
      'paid_amount_paise', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        workerId,
        weekStartDate,
        weekEndDate,
        fullDaysCount,
        halfDaysCount,
        absentDaysCount,
        grossEarningsPaise,
        advancesAppliedPaise,
        previousPaymentsPaise,
        paidAmountPaise,
        status,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weekly_settlements';
  @override
  VerificationContext validateIntegrity(Insertable<WeeklySettlement> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('worker_id')) {
      context.handle(_workerIdMeta,
          workerId.isAcceptableOrUnknown(data['worker_id']!, _workerIdMeta));
    } else if (isInserting) {
      context.missing(_workerIdMeta);
    }
    if (data.containsKey('week_start_date')) {
      context.handle(
          _weekStartDateMeta,
          weekStartDate.isAcceptableOrUnknown(
              data['week_start_date']!, _weekStartDateMeta));
    } else if (isInserting) {
      context.missing(_weekStartDateMeta);
    }
    if (data.containsKey('week_end_date')) {
      context.handle(
          _weekEndDateMeta,
          weekEndDate.isAcceptableOrUnknown(
              data['week_end_date']!, _weekEndDateMeta));
    } else if (isInserting) {
      context.missing(_weekEndDateMeta);
    }
    if (data.containsKey('full_days_count')) {
      context.handle(
          _fullDaysCountMeta,
          fullDaysCount.isAcceptableOrUnknown(
              data['full_days_count']!, _fullDaysCountMeta));
    }
    if (data.containsKey('half_days_count')) {
      context.handle(
          _halfDaysCountMeta,
          halfDaysCount.isAcceptableOrUnknown(
              data['half_days_count']!, _halfDaysCountMeta));
    }
    if (data.containsKey('absent_days_count')) {
      context.handle(
          _absentDaysCountMeta,
          absentDaysCount.isAcceptableOrUnknown(
              data['absent_days_count']!, _absentDaysCountMeta));
    }
    if (data.containsKey('gross_earnings_paise')) {
      context.handle(
          _grossEarningsPaiseMeta,
          grossEarningsPaise.isAcceptableOrUnknown(
              data['gross_earnings_paise']!, _grossEarningsPaiseMeta));
    }
    if (data.containsKey('advances_applied_paise')) {
      context.handle(
          _advancesAppliedPaiseMeta,
          advancesAppliedPaise.isAcceptableOrUnknown(
              data['advances_applied_paise']!, _advancesAppliedPaiseMeta));
    }
    if (data.containsKey('previous_payments_paise')) {
      context.handle(
          _previousPaymentsPaiseMeta,
          previousPaymentsPaise.isAcceptableOrUnknown(
              data['previous_payments_paise']!, _previousPaymentsPaiseMeta));
    }
    if (data.containsKey('paid_amount_paise')) {
      context.handle(
          _paidAmountPaiseMeta,
          paidAmountPaise.isAcceptableOrUnknown(
              data['paid_amount_paise']!, _paidAmountPaiseMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeeklySettlement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeeklySettlement(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      workerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_id'])!,
      weekStartDate: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}week_start_date'])!,
      weekEndDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}week_end_date'])!,
      fullDaysCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}full_days_count'])!,
      halfDaysCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}half_days_count'])!,
      absentDaysCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}absent_days_count'])!,
      grossEarningsPaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}gross_earnings_paise'])!,
      advancesAppliedPaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}advances_applied_paise'])!,
      previousPaymentsPaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}previous_payments_paise'])!,
      paidAmountPaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}paid_amount_paise'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WeeklySettlementsTable createAlias(String alias) {
    return $WeeklySettlementsTable(attachedDatabase, alias);
  }
}

class WeeklySettlement extends DataClass
    implements Insertable<WeeklySettlement> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String workerId;
  final String weekStartDate;
  final String weekEndDate;
  final int fullDaysCount;
  final int halfDaysCount;
  final int absentDaysCount;
  final int grossEarningsPaise;
  final int advancesAppliedPaise;
  final int previousPaymentsPaise;
  final int paidAmountPaise;
  final String status;
  final int version;
  final String createdAt;
  final String updatedAt;
  const WeeklySettlement(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.workerId,
      required this.weekStartDate,
      required this.weekEndDate,
      required this.fullDaysCount,
      required this.halfDaysCount,
      required this.absentDaysCount,
      required this.grossEarningsPaise,
      required this.advancesAppliedPaise,
      required this.previousPaymentsPaise,
      required this.paidAmountPaise,
      required this.status,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['worker_id'] = Variable<String>(workerId);
    map['week_start_date'] = Variable<String>(weekStartDate);
    map['week_end_date'] = Variable<String>(weekEndDate);
    map['full_days_count'] = Variable<int>(fullDaysCount);
    map['half_days_count'] = Variable<int>(halfDaysCount);
    map['absent_days_count'] = Variable<int>(absentDaysCount);
    map['gross_earnings_paise'] = Variable<int>(grossEarningsPaise);
    map['advances_applied_paise'] = Variable<int>(advancesAppliedPaise);
    map['previous_payments_paise'] = Variable<int>(previousPaymentsPaise);
    map['paid_amount_paise'] = Variable<int>(paidAmountPaise);
    map['status'] = Variable<String>(status);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  WeeklySettlementsCompanion toCompanion(bool nullToAbsent) {
    return WeeklySettlementsCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      workerId: Value(workerId),
      weekStartDate: Value(weekStartDate),
      weekEndDate: Value(weekEndDate),
      fullDaysCount: Value(fullDaysCount),
      halfDaysCount: Value(halfDaysCount),
      absentDaysCount: Value(absentDaysCount),
      grossEarningsPaise: Value(grossEarningsPaise),
      advancesAppliedPaise: Value(advancesAppliedPaise),
      previousPaymentsPaise: Value(previousPaymentsPaise),
      paidAmountPaise: Value(paidAmountPaise),
      status: Value(status),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WeeklySettlement.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeeklySettlement(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      workerId: serializer.fromJson<String>(json['workerId']),
      weekStartDate: serializer.fromJson<String>(json['weekStartDate']),
      weekEndDate: serializer.fromJson<String>(json['weekEndDate']),
      fullDaysCount: serializer.fromJson<int>(json['fullDaysCount']),
      halfDaysCount: serializer.fromJson<int>(json['halfDaysCount']),
      absentDaysCount: serializer.fromJson<int>(json['absentDaysCount']),
      grossEarningsPaise: serializer.fromJson<int>(json['grossEarningsPaise']),
      advancesAppliedPaise:
          serializer.fromJson<int>(json['advancesAppliedPaise']),
      previousPaymentsPaise:
          serializer.fromJson<int>(json['previousPaymentsPaise']),
      paidAmountPaise: serializer.fromJson<int>(json['paidAmountPaise']),
      status: serializer.fromJson<String>(json['status']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'workerId': serializer.toJson<String>(workerId),
      'weekStartDate': serializer.toJson<String>(weekStartDate),
      'weekEndDate': serializer.toJson<String>(weekEndDate),
      'fullDaysCount': serializer.toJson<int>(fullDaysCount),
      'halfDaysCount': serializer.toJson<int>(halfDaysCount),
      'absentDaysCount': serializer.toJson<int>(absentDaysCount),
      'grossEarningsPaise': serializer.toJson<int>(grossEarningsPaise),
      'advancesAppliedPaise': serializer.toJson<int>(advancesAppliedPaise),
      'previousPaymentsPaise': serializer.toJson<int>(previousPaymentsPaise),
      'paidAmountPaise': serializer.toJson<int>(paidAmountPaise),
      'status': serializer.toJson<String>(status),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  WeeklySettlement copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? workerId,
          String? weekStartDate,
          String? weekEndDate,
          int? fullDaysCount,
          int? halfDaysCount,
          int? absentDaysCount,
          int? grossEarningsPaise,
          int? advancesAppliedPaise,
          int? previousPaymentsPaise,
          int? paidAmountPaise,
          String? status,
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      WeeklySettlement(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        workerId: workerId ?? this.workerId,
        weekStartDate: weekStartDate ?? this.weekStartDate,
        weekEndDate: weekEndDate ?? this.weekEndDate,
        fullDaysCount: fullDaysCount ?? this.fullDaysCount,
        halfDaysCount: halfDaysCount ?? this.halfDaysCount,
        absentDaysCount: absentDaysCount ?? this.absentDaysCount,
        grossEarningsPaise: grossEarningsPaise ?? this.grossEarningsPaise,
        advancesAppliedPaise: advancesAppliedPaise ?? this.advancesAppliedPaise,
        previousPaymentsPaise:
            previousPaymentsPaise ?? this.previousPaymentsPaise,
        paidAmountPaise: paidAmountPaise ?? this.paidAmountPaise,
        status: status ?? this.status,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WeeklySettlement copyWithCompanion(WeeklySettlementsCompanion data) {
    return WeeklySettlement(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      workerId: data.workerId.present ? data.workerId.value : this.workerId,
      weekStartDate: data.weekStartDate.present
          ? data.weekStartDate.value
          : this.weekStartDate,
      weekEndDate:
          data.weekEndDate.present ? data.weekEndDate.value : this.weekEndDate,
      fullDaysCount: data.fullDaysCount.present
          ? data.fullDaysCount.value
          : this.fullDaysCount,
      halfDaysCount: data.halfDaysCount.present
          ? data.halfDaysCount.value
          : this.halfDaysCount,
      absentDaysCount: data.absentDaysCount.present
          ? data.absentDaysCount.value
          : this.absentDaysCount,
      grossEarningsPaise: data.grossEarningsPaise.present
          ? data.grossEarningsPaise.value
          : this.grossEarningsPaise,
      advancesAppliedPaise: data.advancesAppliedPaise.present
          ? data.advancesAppliedPaise.value
          : this.advancesAppliedPaise,
      previousPaymentsPaise: data.previousPaymentsPaise.present
          ? data.previousPaymentsPaise.value
          : this.previousPaymentsPaise,
      paidAmountPaise: data.paidAmountPaise.present
          ? data.paidAmountPaise.value
          : this.paidAmountPaise,
      status: data.status.present ? data.status.value : this.status,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeeklySettlement(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('weekEndDate: $weekEndDate, ')
          ..write('fullDaysCount: $fullDaysCount, ')
          ..write('halfDaysCount: $halfDaysCount, ')
          ..write('absentDaysCount: $absentDaysCount, ')
          ..write('grossEarningsPaise: $grossEarningsPaise, ')
          ..write('advancesAppliedPaise: $advancesAppliedPaise, ')
          ..write('previousPaymentsPaise: $previousPaymentsPaise, ')
          ..write('paidAmountPaise: $paidAmountPaise, ')
          ..write('status: $status, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      workerId,
      weekStartDate,
      weekEndDate,
      fullDaysCount,
      halfDaysCount,
      absentDaysCount,
      grossEarningsPaise,
      advancesAppliedPaise,
      previousPaymentsPaise,
      paidAmountPaise,
      status,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeeklySettlement &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.workerId == this.workerId &&
          other.weekStartDate == this.weekStartDate &&
          other.weekEndDate == this.weekEndDate &&
          other.fullDaysCount == this.fullDaysCount &&
          other.halfDaysCount == this.halfDaysCount &&
          other.absentDaysCount == this.absentDaysCount &&
          other.grossEarningsPaise == this.grossEarningsPaise &&
          other.advancesAppliedPaise == this.advancesAppliedPaise &&
          other.previousPaymentsPaise == this.previousPaymentsPaise &&
          other.paidAmountPaise == this.paidAmountPaise &&
          other.status == this.status &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WeeklySettlementsCompanion extends UpdateCompanion<WeeklySettlement> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> workerId;
  final Value<String> weekStartDate;
  final Value<String> weekEndDate;
  final Value<int> fullDaysCount;
  final Value<int> halfDaysCount;
  final Value<int> absentDaysCount;
  final Value<int> grossEarningsPaise;
  final Value<int> advancesAppliedPaise;
  final Value<int> previousPaymentsPaise;
  final Value<int> paidAmountPaise;
  final Value<String> status;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const WeeklySettlementsCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.workerId = const Value.absent(),
    this.weekStartDate = const Value.absent(),
    this.weekEndDate = const Value.absent(),
    this.fullDaysCount = const Value.absent(),
    this.halfDaysCount = const Value.absent(),
    this.absentDaysCount = const Value.absent(),
    this.grossEarningsPaise = const Value.absent(),
    this.advancesAppliedPaise = const Value.absent(),
    this.previousPaymentsPaise = const Value.absent(),
    this.paidAmountPaise = const Value.absent(),
    this.status = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeeklySettlementsCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String workerId,
    required String weekStartDate,
    required String weekEndDate,
    this.fullDaysCount = const Value.absent(),
    this.halfDaysCount = const Value.absent(),
    this.absentDaysCount = const Value.absent(),
    this.grossEarningsPaise = const Value.absent(),
    this.advancesAppliedPaise = const Value.absent(),
    this.previousPaymentsPaise = const Value.absent(),
    this.paidAmountPaise = const Value.absent(),
    this.status = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        workerId = Value(workerId),
        weekStartDate = Value(weekStartDate),
        weekEndDate = Value(weekEndDate),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WeeklySettlement> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? workerId,
    Expression<String>? weekStartDate,
    Expression<String>? weekEndDate,
    Expression<int>? fullDaysCount,
    Expression<int>? halfDaysCount,
    Expression<int>? absentDaysCount,
    Expression<int>? grossEarningsPaise,
    Expression<int>? advancesAppliedPaise,
    Expression<int>? previousPaymentsPaise,
    Expression<int>? paidAmountPaise,
    Expression<String>? status,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (workerId != null) 'worker_id': workerId,
      if (weekStartDate != null) 'week_start_date': weekStartDate,
      if (weekEndDate != null) 'week_end_date': weekEndDate,
      if (fullDaysCount != null) 'full_days_count': fullDaysCount,
      if (halfDaysCount != null) 'half_days_count': halfDaysCount,
      if (absentDaysCount != null) 'absent_days_count': absentDaysCount,
      if (grossEarningsPaise != null)
        'gross_earnings_paise': grossEarningsPaise,
      if (advancesAppliedPaise != null)
        'advances_applied_paise': advancesAppliedPaise,
      if (previousPaymentsPaise != null)
        'previous_payments_paise': previousPaymentsPaise,
      if (paidAmountPaise != null) 'paid_amount_paise': paidAmountPaise,
      if (status != null) 'status': status,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeeklySettlementsCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? workerId,
      Value<String>? weekStartDate,
      Value<String>? weekEndDate,
      Value<int>? fullDaysCount,
      Value<int>? halfDaysCount,
      Value<int>? absentDaysCount,
      Value<int>? grossEarningsPaise,
      Value<int>? advancesAppliedPaise,
      Value<int>? previousPaymentsPaise,
      Value<int>? paidAmountPaise,
      Value<String>? status,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return WeeklySettlementsCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      workerId: workerId ?? this.workerId,
      weekStartDate: weekStartDate ?? this.weekStartDate,
      weekEndDate: weekEndDate ?? this.weekEndDate,
      fullDaysCount: fullDaysCount ?? this.fullDaysCount,
      halfDaysCount: halfDaysCount ?? this.halfDaysCount,
      absentDaysCount: absentDaysCount ?? this.absentDaysCount,
      grossEarningsPaise: grossEarningsPaise ?? this.grossEarningsPaise,
      advancesAppliedPaise: advancesAppliedPaise ?? this.advancesAppliedPaise,
      previousPaymentsPaise:
          previousPaymentsPaise ?? this.previousPaymentsPaise,
      paidAmountPaise: paidAmountPaise ?? this.paidAmountPaise,
      status: status ?? this.status,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (workerId.present) {
      map['worker_id'] = Variable<String>(workerId.value);
    }
    if (weekStartDate.present) {
      map['week_start_date'] = Variable<String>(weekStartDate.value);
    }
    if (weekEndDate.present) {
      map['week_end_date'] = Variable<String>(weekEndDate.value);
    }
    if (fullDaysCount.present) {
      map['full_days_count'] = Variable<int>(fullDaysCount.value);
    }
    if (halfDaysCount.present) {
      map['half_days_count'] = Variable<int>(halfDaysCount.value);
    }
    if (absentDaysCount.present) {
      map['absent_days_count'] = Variable<int>(absentDaysCount.value);
    }
    if (grossEarningsPaise.present) {
      map['gross_earnings_paise'] = Variable<int>(grossEarningsPaise.value);
    }
    if (advancesAppliedPaise.present) {
      map['advances_applied_paise'] = Variable<int>(advancesAppliedPaise.value);
    }
    if (previousPaymentsPaise.present) {
      map['previous_payments_paise'] =
          Variable<int>(previousPaymentsPaise.value);
    }
    if (paidAmountPaise.present) {
      map['paid_amount_paise'] = Variable<int>(paidAmountPaise.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeeklySettlementsCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('weekEndDate: $weekEndDate, ')
          ..write('fullDaysCount: $fullDaysCount, ')
          ..write('halfDaysCount: $halfDaysCount, ')
          ..write('absentDaysCount: $absentDaysCount, ')
          ..write('grossEarningsPaise: $grossEarningsPaise, ')
          ..write('advancesAppliedPaise: $advancesAppliedPaise, ')
          ..write('previousPaymentsPaise: $previousPaymentsPaise, ')
          ..write('paidAmountPaise: $paidAmountPaise, ')
          ..write('status: $status, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkerPaymentsTable extends WorkerPayments
    with TableInfo<$WorkerPaymentsTable, WorkerPayment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkerPaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workerIdMeta =
      const VerificationMeta('workerId');
  @override
  late final GeneratedColumn<String> workerId = GeneratedColumn<String>(
      'worker_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES workers (id)'));
  static const VerificationMeta _settlementIdMeta =
      const VerificationMeta('settlementId');
  @override
  late final GeneratedColumn<String> settlementId = GeneratedColumn<String>(
      'settlement_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES weekly_settlements (id)'));
  static const VerificationMeta _clientRequestIdMeta =
      const VerificationMeta('clientRequestId');
  @override
  late final GeneratedColumn<String> clientRequestId = GeneratedColumn<String>(
      'client_request_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _receiptNumberMeta =
      const VerificationMeta('receiptNumber');
  @override
  late final GeneratedColumn<String> receiptNumber = GeneratedColumn<String>(
      'receipt_number', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountPaiseMeta =
      const VerificationMeta('amountPaise');
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
      'amount_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _paymentDateMeta =
      const VerificationMeta('paymentDate');
  @override
  late final GeneratedColumn<String> paymentDate = GeneratedColumn<String>(
      'payment_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentMethodMeta =
      const VerificationMeta('paymentMethod');
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
      'payment_method', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isReversalMeta =
      const VerificationMeta('isReversal');
  @override
  late final GeneratedColumn<bool> isReversal = GeneratedColumn<bool>(
      'is_reversal', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_reversal" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _reversesIdMeta =
      const VerificationMeta('reversesId');
  @override
  late final GeneratedColumn<String> reversesId = GeneratedColumn<String>(
      'reverses_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        workerId,
        settlementId,
        clientRequestId,
        receiptNumber,
        amountPaise,
        paymentDate,
        paymentMethod,
        note,
        isReversal,
        reversesId,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'worker_payments';
  @override
  VerificationContext validateIntegrity(Insertable<WorkerPayment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('worker_id')) {
      context.handle(_workerIdMeta,
          workerId.isAcceptableOrUnknown(data['worker_id']!, _workerIdMeta));
    } else if (isInserting) {
      context.missing(_workerIdMeta);
    }
    if (data.containsKey('settlement_id')) {
      context.handle(
          _settlementIdMeta,
          settlementId.isAcceptableOrUnknown(
              data['settlement_id']!, _settlementIdMeta));
    }
    if (data.containsKey('client_request_id')) {
      context.handle(
          _clientRequestIdMeta,
          clientRequestId.isAcceptableOrUnknown(
              data['client_request_id']!, _clientRequestIdMeta));
    } else if (isInserting) {
      context.missing(_clientRequestIdMeta);
    }
    if (data.containsKey('receipt_number')) {
      context.handle(
          _receiptNumberMeta,
          receiptNumber.isAcceptableOrUnknown(
              data['receipt_number']!, _receiptNumberMeta));
    } else if (isInserting) {
      context.missing(_receiptNumberMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
          _amountPaiseMeta,
          amountPaise.isAcceptableOrUnknown(
              data['amount_paise']!, _amountPaiseMeta));
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('payment_date')) {
      context.handle(
          _paymentDateMeta,
          paymentDate.isAcceptableOrUnknown(
              data['payment_date']!, _paymentDateMeta));
    } else if (isInserting) {
      context.missing(_paymentDateMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
          _paymentMethodMeta,
          paymentMethod.isAcceptableOrUnknown(
              data['payment_method']!, _paymentMethodMeta));
    } else if (isInserting) {
      context.missing(_paymentMethodMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('is_reversal')) {
      context.handle(
          _isReversalMeta,
          isReversal.isAcceptableOrUnknown(
              data['is_reversal']!, _isReversalMeta));
    }
    if (data.containsKey('reverses_id')) {
      context.handle(
          _reversesIdMeta,
          reversesId.isAcceptableOrUnknown(
              data['reverses_id']!, _reversesIdMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkerPayment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkerPayment(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      workerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}worker_id'])!,
      settlementId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}settlement_id']),
      clientRequestId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}client_request_id'])!,
      receiptNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}receipt_number'])!,
      amountPaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_paise'])!,
      paymentDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_date'])!,
      paymentMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_method'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      isReversal: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_reversal'])!,
      reversesId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reverses_id']),
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WorkerPaymentsTable createAlias(String alias) {
    return $WorkerPaymentsTable(attachedDatabase, alias);
  }
}

class WorkerPayment extends DataClass implements Insertable<WorkerPayment> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String workerId;
  final String? settlementId;
  final String clientRequestId;
  final String receiptNumber;
  final int amountPaise;
  final String paymentDate;
  final String paymentMethod;
  final String? note;
  final bool isReversal;
  final String? reversesId;
  final int version;
  final String createdAt;
  final String updatedAt;
  const WorkerPayment(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.workerId,
      this.settlementId,
      required this.clientRequestId,
      required this.receiptNumber,
      required this.amountPaise,
      required this.paymentDate,
      required this.paymentMethod,
      this.note,
      required this.isReversal,
      this.reversesId,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['worker_id'] = Variable<String>(workerId);
    if (!nullToAbsent || settlementId != null) {
      map['settlement_id'] = Variable<String>(settlementId);
    }
    map['client_request_id'] = Variable<String>(clientRequestId);
    map['receipt_number'] = Variable<String>(receiptNumber);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['payment_date'] = Variable<String>(paymentDate);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['is_reversal'] = Variable<bool>(isReversal);
    if (!nullToAbsent || reversesId != null) {
      map['reverses_id'] = Variable<String>(reversesId);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  WorkerPaymentsCompanion toCompanion(bool nullToAbsent) {
    return WorkerPaymentsCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      workerId: Value(workerId),
      settlementId: settlementId == null && nullToAbsent
          ? const Value.absent()
          : Value(settlementId),
      clientRequestId: Value(clientRequestId),
      receiptNumber: Value(receiptNumber),
      amountPaise: Value(amountPaise),
      paymentDate: Value(paymentDate),
      paymentMethod: Value(paymentMethod),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      isReversal: Value(isReversal),
      reversesId: reversesId == null && nullToAbsent
          ? const Value.absent()
          : Value(reversesId),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkerPayment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkerPayment(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      workerId: serializer.fromJson<String>(json['workerId']),
      settlementId: serializer.fromJson<String?>(json['settlementId']),
      clientRequestId: serializer.fromJson<String>(json['clientRequestId']),
      receiptNumber: serializer.fromJson<String>(json['receiptNumber']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      paymentDate: serializer.fromJson<String>(json['paymentDate']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      note: serializer.fromJson<String?>(json['note']),
      isReversal: serializer.fromJson<bool>(json['isReversal']),
      reversesId: serializer.fromJson<String?>(json['reversesId']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'workerId': serializer.toJson<String>(workerId),
      'settlementId': serializer.toJson<String?>(settlementId),
      'clientRequestId': serializer.toJson<String>(clientRequestId),
      'receiptNumber': serializer.toJson<String>(receiptNumber),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'paymentDate': serializer.toJson<String>(paymentDate),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'note': serializer.toJson<String?>(note),
      'isReversal': serializer.toJson<bool>(isReversal),
      'reversesId': serializer.toJson<String?>(reversesId),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  WorkerPayment copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? workerId,
          Value<String?> settlementId = const Value.absent(),
          String? clientRequestId,
          String? receiptNumber,
          int? amountPaise,
          String? paymentDate,
          String? paymentMethod,
          Value<String?> note = const Value.absent(),
          bool? isReversal,
          Value<String?> reversesId = const Value.absent(),
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      WorkerPayment(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        workerId: workerId ?? this.workerId,
        settlementId:
            settlementId.present ? settlementId.value : this.settlementId,
        clientRequestId: clientRequestId ?? this.clientRequestId,
        receiptNumber: receiptNumber ?? this.receiptNumber,
        amountPaise: amountPaise ?? this.amountPaise,
        paymentDate: paymentDate ?? this.paymentDate,
        paymentMethod: paymentMethod ?? this.paymentMethod,
        note: note.present ? note.value : this.note,
        isReversal: isReversal ?? this.isReversal,
        reversesId: reversesId.present ? reversesId.value : this.reversesId,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WorkerPayment copyWithCompanion(WorkerPaymentsCompanion data) {
    return WorkerPayment(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      workerId: data.workerId.present ? data.workerId.value : this.workerId,
      settlementId: data.settlementId.present
          ? data.settlementId.value
          : this.settlementId,
      clientRequestId: data.clientRequestId.present
          ? data.clientRequestId.value
          : this.clientRequestId,
      receiptNumber: data.receiptNumber.present
          ? data.receiptNumber.value
          : this.receiptNumber,
      amountPaise:
          data.amountPaise.present ? data.amountPaise.value : this.amountPaise,
      paymentDate:
          data.paymentDate.present ? data.paymentDate.value : this.paymentDate,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      note: data.note.present ? data.note.value : this.note,
      isReversal:
          data.isReversal.present ? data.isReversal.value : this.isReversal,
      reversesId:
          data.reversesId.present ? data.reversesId.value : this.reversesId,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkerPayment(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('settlementId: $settlementId, ')
          ..write('clientRequestId: $clientRequestId, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('isReversal: $isReversal, ')
          ..write('reversesId: $reversesId, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      workerId,
      settlementId,
      clientRequestId,
      receiptNumber,
      amountPaise,
      paymentDate,
      paymentMethod,
      note,
      isReversal,
      reversesId,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkerPayment &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.workerId == this.workerId &&
          other.settlementId == this.settlementId &&
          other.clientRequestId == this.clientRequestId &&
          other.receiptNumber == this.receiptNumber &&
          other.amountPaise == this.amountPaise &&
          other.paymentDate == this.paymentDate &&
          other.paymentMethod == this.paymentMethod &&
          other.note == this.note &&
          other.isReversal == this.isReversal &&
          other.reversesId == this.reversesId &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkerPaymentsCompanion extends UpdateCompanion<WorkerPayment> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> workerId;
  final Value<String?> settlementId;
  final Value<String> clientRequestId;
  final Value<String> receiptNumber;
  final Value<int> amountPaise;
  final Value<String> paymentDate;
  final Value<String> paymentMethod;
  final Value<String?> note;
  final Value<bool> isReversal;
  final Value<String?> reversesId;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const WorkerPaymentsCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.workerId = const Value.absent(),
    this.settlementId = const Value.absent(),
    this.clientRequestId = const Value.absent(),
    this.receiptNumber = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.paymentDate = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.note = const Value.absent(),
    this.isReversal = const Value.absent(),
    this.reversesId = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkerPaymentsCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String workerId,
    this.settlementId = const Value.absent(),
    required String clientRequestId,
    required String receiptNumber,
    required int amountPaise,
    required String paymentDate,
    required String paymentMethod,
    this.note = const Value.absent(),
    this.isReversal = const Value.absent(),
    this.reversesId = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        workerId = Value(workerId),
        clientRequestId = Value(clientRequestId),
        receiptNumber = Value(receiptNumber),
        amountPaise = Value(amountPaise),
        paymentDate = Value(paymentDate),
        paymentMethod = Value(paymentMethod),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WorkerPayment> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? workerId,
    Expression<String>? settlementId,
    Expression<String>? clientRequestId,
    Expression<String>? receiptNumber,
    Expression<int>? amountPaise,
    Expression<String>? paymentDate,
    Expression<String>? paymentMethod,
    Expression<String>? note,
    Expression<bool>? isReversal,
    Expression<String>? reversesId,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (workerId != null) 'worker_id': workerId,
      if (settlementId != null) 'settlement_id': settlementId,
      if (clientRequestId != null) 'client_request_id': clientRequestId,
      if (receiptNumber != null) 'receipt_number': receiptNumber,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (paymentDate != null) 'payment_date': paymentDate,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (note != null) 'note': note,
      if (isReversal != null) 'is_reversal': isReversal,
      if (reversesId != null) 'reverses_id': reversesId,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkerPaymentsCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? workerId,
      Value<String?>? settlementId,
      Value<String>? clientRequestId,
      Value<String>? receiptNumber,
      Value<int>? amountPaise,
      Value<String>? paymentDate,
      Value<String>? paymentMethod,
      Value<String?>? note,
      Value<bool>? isReversal,
      Value<String?>? reversesId,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return WorkerPaymentsCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      workerId: workerId ?? this.workerId,
      settlementId: settlementId ?? this.settlementId,
      clientRequestId: clientRequestId ?? this.clientRequestId,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      amountPaise: amountPaise ?? this.amountPaise,
      paymentDate: paymentDate ?? this.paymentDate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      note: note ?? this.note,
      isReversal: isReversal ?? this.isReversal,
      reversesId: reversesId ?? this.reversesId,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (workerId.present) {
      map['worker_id'] = Variable<String>(workerId.value);
    }
    if (settlementId.present) {
      map['settlement_id'] = Variable<String>(settlementId.value);
    }
    if (clientRequestId.present) {
      map['client_request_id'] = Variable<String>(clientRequestId.value);
    }
    if (receiptNumber.present) {
      map['receipt_number'] = Variable<String>(receiptNumber.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (paymentDate.present) {
      map['payment_date'] = Variable<String>(paymentDate.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isReversal.present) {
      map['is_reversal'] = Variable<bool>(isReversal.value);
    }
    if (reversesId.present) {
      map['reverses_id'] = Variable<String>(reversesId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkerPaymentsCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workerId: $workerId, ')
          ..write('settlementId: $settlementId, ')
          ..write('clientRequestId: $clientRequestId, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('isReversal: $isReversal, ')
          ..write('reversesId: $reversesId, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentAllocationsTable extends PaymentAllocations
    with TableInfo<$PaymentAllocationsTable, PaymentAllocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentAllocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _settlementIdMeta =
      const VerificationMeta('settlementId');
  @override
  late final GeneratedColumn<String> settlementId = GeneratedColumn<String>(
      'settlement_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES weekly_settlements (id)'));
  static const VerificationMeta _paymentIdMeta =
      const VerificationMeta('paymentId');
  @override
  late final GeneratedColumn<String> paymentId = GeneratedColumn<String>(
      'payment_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES worker_payments (id)'));
  static const VerificationMeta _advanceIdMeta =
      const VerificationMeta('advanceId');
  @override
  late final GeneratedColumn<String> advanceId = GeneratedColumn<String>(
      'advance_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES worker_advances (id)'));
  static const VerificationMeta _allocationTypeMeta =
      const VerificationMeta('allocationType');
  @override
  late final GeneratedColumn<String> allocationType = GeneratedColumn<String>(
      'allocation_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountPaiseMeta =
      const VerificationMeta('amountPaise');
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
      'amount_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        settlementId,
        paymentId,
        advanceId,
        allocationType,
        amountPaise,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_allocations';
  @override
  VerificationContext validateIntegrity(Insertable<PaymentAllocation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('settlement_id')) {
      context.handle(
          _settlementIdMeta,
          settlementId.isAcceptableOrUnknown(
              data['settlement_id']!, _settlementIdMeta));
    } else if (isInserting) {
      context.missing(_settlementIdMeta);
    }
    if (data.containsKey('payment_id')) {
      context.handle(_paymentIdMeta,
          paymentId.isAcceptableOrUnknown(data['payment_id']!, _paymentIdMeta));
    }
    if (data.containsKey('advance_id')) {
      context.handle(_advanceIdMeta,
          advanceId.isAcceptableOrUnknown(data['advance_id']!, _advanceIdMeta));
    }
    if (data.containsKey('allocation_type')) {
      context.handle(
          _allocationTypeMeta,
          allocationType.isAcceptableOrUnknown(
              data['allocation_type']!, _allocationTypeMeta));
    } else if (isInserting) {
      context.missing(_allocationTypeMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
          _amountPaiseMeta,
          amountPaise.isAcceptableOrUnknown(
              data['amount_paise']!, _amountPaiseMeta));
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentAllocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentAllocation(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      settlementId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}settlement_id'])!,
      paymentId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_id']),
      advanceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}advance_id']),
      allocationType: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}allocation_type'])!,
      amountPaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_paise'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PaymentAllocationsTable createAlias(String alias) {
    return $PaymentAllocationsTable(attachedDatabase, alias);
  }
}

class PaymentAllocation extends DataClass
    implements Insertable<PaymentAllocation> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String settlementId;
  final String? paymentId;
  final String? advanceId;
  final String allocationType;
  final int amountPaise;
  final String createdAt;
  final String updatedAt;
  const PaymentAllocation(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.settlementId,
      this.paymentId,
      this.advanceId,
      required this.allocationType,
      required this.amountPaise,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['settlement_id'] = Variable<String>(settlementId);
    if (!nullToAbsent || paymentId != null) {
      map['payment_id'] = Variable<String>(paymentId);
    }
    if (!nullToAbsent || advanceId != null) {
      map['advance_id'] = Variable<String>(advanceId);
    }
    map['allocation_type'] = Variable<String>(allocationType);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  PaymentAllocationsCompanion toCompanion(bool nullToAbsent) {
    return PaymentAllocationsCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      settlementId: Value(settlementId),
      paymentId: paymentId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentId),
      advanceId: advanceId == null && nullToAbsent
          ? const Value.absent()
          : Value(advanceId),
      allocationType: Value(allocationType),
      amountPaise: Value(amountPaise),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PaymentAllocation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentAllocation(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      settlementId: serializer.fromJson<String>(json['settlementId']),
      paymentId: serializer.fromJson<String?>(json['paymentId']),
      advanceId: serializer.fromJson<String?>(json['advanceId']),
      allocationType: serializer.fromJson<String>(json['allocationType']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'settlementId': serializer.toJson<String>(settlementId),
      'paymentId': serializer.toJson<String?>(paymentId),
      'advanceId': serializer.toJson<String?>(advanceId),
      'allocationType': serializer.toJson<String>(allocationType),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  PaymentAllocation copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? settlementId,
          Value<String?> paymentId = const Value.absent(),
          Value<String?> advanceId = const Value.absent(),
          String? allocationType,
          int? amountPaise,
          String? createdAt,
          String? updatedAt}) =>
      PaymentAllocation(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        settlementId: settlementId ?? this.settlementId,
        paymentId: paymentId.present ? paymentId.value : this.paymentId,
        advanceId: advanceId.present ? advanceId.value : this.advanceId,
        allocationType: allocationType ?? this.allocationType,
        amountPaise: amountPaise ?? this.amountPaise,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  PaymentAllocation copyWithCompanion(PaymentAllocationsCompanion data) {
    return PaymentAllocation(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      settlementId: data.settlementId.present
          ? data.settlementId.value
          : this.settlementId,
      paymentId: data.paymentId.present ? data.paymentId.value : this.paymentId,
      advanceId: data.advanceId.present ? data.advanceId.value : this.advanceId,
      allocationType: data.allocationType.present
          ? data.allocationType.value
          : this.allocationType,
      amountPaise:
          data.amountPaise.present ? data.amountPaise.value : this.amountPaise,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentAllocation(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('settlementId: $settlementId, ')
          ..write('paymentId: $paymentId, ')
          ..write('advanceId: $advanceId, ')
          ..write('allocationType: $allocationType, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      settlementId,
      paymentId,
      advanceId,
      allocationType,
      amountPaise,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentAllocation &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.settlementId == this.settlementId &&
          other.paymentId == this.paymentId &&
          other.advanceId == this.advanceId &&
          other.allocationType == this.allocationType &&
          other.amountPaise == this.amountPaise &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PaymentAllocationsCompanion extends UpdateCompanion<PaymentAllocation> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> settlementId;
  final Value<String?> paymentId;
  final Value<String?> advanceId;
  final Value<String> allocationType;
  final Value<int> amountPaise;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const PaymentAllocationsCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.settlementId = const Value.absent(),
    this.paymentId = const Value.absent(),
    this.advanceId = const Value.absent(),
    this.allocationType = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentAllocationsCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String settlementId,
    this.paymentId = const Value.absent(),
    this.advanceId = const Value.absent(),
    required String allocationType,
    required int amountPaise,
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        settlementId = Value(settlementId),
        allocationType = Value(allocationType),
        amountPaise = Value(amountPaise),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<PaymentAllocation> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? settlementId,
    Expression<String>? paymentId,
    Expression<String>? advanceId,
    Expression<String>? allocationType,
    Expression<int>? amountPaise,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (settlementId != null) 'settlement_id': settlementId,
      if (paymentId != null) 'payment_id': paymentId,
      if (advanceId != null) 'advance_id': advanceId,
      if (allocationType != null) 'allocation_type': allocationType,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentAllocationsCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? settlementId,
      Value<String?>? paymentId,
      Value<String?>? advanceId,
      Value<String>? allocationType,
      Value<int>? amountPaise,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return PaymentAllocationsCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      settlementId: settlementId ?? this.settlementId,
      paymentId: paymentId ?? this.paymentId,
      advanceId: advanceId ?? this.advanceId,
      allocationType: allocationType ?? this.allocationType,
      amountPaise: amountPaise ?? this.amountPaise,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (settlementId.present) {
      map['settlement_id'] = Variable<String>(settlementId.value);
    }
    if (paymentId.present) {
      map['payment_id'] = Variable<String>(paymentId.value);
    }
    if (advanceId.present) {
      map['advance_id'] = Variable<String>(advanceId.value);
    }
    if (allocationType.present) {
      map['allocation_type'] = Variable<String>(allocationType.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentAllocationsCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('settlementId: $settlementId, ')
          ..write('paymentId: $paymentId, ')
          ..write('advanceId: $advanceId, ')
          ..write('allocationType: $allocationType, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
      'action', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _beforeDataJsonMeta =
      const VerificationMeta('beforeDataJson');
  @override
  late final GeneratedColumn<String> beforeDataJson = GeneratedColumn<String>(
      'before_data_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _afterDataJsonMeta =
      const VerificationMeta('afterDataJson');
  @override
  late final GeneratedColumn<String> afterDataJson = GeneratedColumn<String>(
      'after_data_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        entityType,
        entityId,
        action,
        beforeDataJson,
        afterDataJson,
        reason,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(Insertable<AuditLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(_actionMeta,
          action.isAcceptableOrUnknown(data['action']!, _actionMeta));
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('before_data_json')) {
      context.handle(
          _beforeDataJsonMeta,
          beforeDataJson.isAcceptableOrUnknown(
              data['before_data_json']!, _beforeDataJsonMeta));
    }
    if (data.containsKey('after_data_json')) {
      context.handle(
          _afterDataJsonMeta,
          afterDataJson.isAcceptableOrUnknown(
              data['after_data_json']!, _afterDataJsonMeta));
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      action: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action'])!,
      beforeDataJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}before_data_json']),
      afterDataJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}after_data_json']),
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String entityType;
  final String entityId;
  final String action;
  final String? beforeDataJson;
  final String? afterDataJson;
  final String? reason;
  final String createdAt;
  const AuditLog(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.entityType,
      required this.entityId,
      required this.action,
      this.beforeDataJson,
      this.afterDataJson,
      this.reason,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || beforeDataJson != null) {
      map['before_data_json'] = Variable<String>(beforeDataJson);
    }
    if (!nullToAbsent || afterDataJson != null) {
      map['after_data_json'] = Variable<String>(afterDataJson);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      action: Value(action),
      beforeDataJson: beforeDataJson == null && nullToAbsent
          ? const Value.absent()
          : Value(beforeDataJson),
      afterDataJson: afterDataJson == null && nullToAbsent
          ? const Value.absent()
          : Value(afterDataJson),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      action: serializer.fromJson<String>(json['action']),
      beforeDataJson: serializer.fromJson<String?>(json['beforeDataJson']),
      afterDataJson: serializer.fromJson<String?>(json['afterDataJson']),
      reason: serializer.fromJson<String?>(json['reason']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'action': serializer.toJson<String>(action),
      'beforeDataJson': serializer.toJson<String?>(beforeDataJson),
      'afterDataJson': serializer.toJson<String?>(afterDataJson),
      'reason': serializer.toJson<String?>(reason),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  AuditLog copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? entityType,
          String? entityId,
          String? action,
          Value<String?> beforeDataJson = const Value.absent(),
          Value<String?> afterDataJson = const Value.absent(),
          Value<String?> reason = const Value.absent(),
          String? createdAt}) =>
      AuditLog(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        action: action ?? this.action,
        beforeDataJson:
            beforeDataJson.present ? beforeDataJson.value : this.beforeDataJson,
        afterDataJson:
            afterDataJson.present ? afterDataJson.value : this.afterDataJson,
        reason: reason.present ? reason.value : this.reason,
        createdAt: createdAt ?? this.createdAt,
      );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      beforeDataJson: data.beforeDataJson.present
          ? data.beforeDataJson.value
          : this.beforeDataJson,
      afterDataJson: data.afterDataJson.present
          ? data.afterDataJson.value
          : this.afterDataJson,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('beforeDataJson: $beforeDataJson, ')
          ..write('afterDataJson: $afterDataJson, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      entityType,
      entityId,
      action,
      beforeDataJson,
      afterDataJson,
      reason,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.beforeDataJson == this.beforeDataJson &&
          other.afterDataJson == this.afterDataJson &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> action;
  final Value<String?> beforeDataJson;
  final Value<String?> afterDataJson;
  final Value<String?> reason;
  final Value<String> createdAt;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.beforeDataJson = const Value.absent(),
    this.afterDataJson = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String entityType,
    required String entityId,
    required String action,
    this.beforeDataJson = const Value.absent(),
    this.afterDataJson = const Value.absent(),
    this.reason = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        entityType = Value(entityType),
        entityId = Value(entityId),
        action = Value(action),
        createdAt = Value(createdAt);
  static Insertable<AuditLog> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? action,
    Expression<String>? beforeDataJson,
    Expression<String>? afterDataJson,
    Expression<String>? reason,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (beforeDataJson != null) 'before_data_json': beforeDataJson,
      if (afterDataJson != null) 'after_data_json': afterDataJson,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? action,
      Value<String?>? beforeDataJson,
      Value<String?>? afterDataJson,
      Value<String?>? reason,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return AuditLogsCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      beforeDataJson: beforeDataJson ?? this.beforeDataJson,
      afterDataJson: afterDataJson ?? this.afterDataJson,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (beforeDataJson.present) {
      map['before_data_json'] = Variable<String>(beforeDataJson.value);
    }
    if (afterDataJson.present) {
      map['after_data_json'] = Variable<String>(afterDataJson.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('beforeDataJson: $beforeDataJson, ')
          ..write('afterDataJson: $afterDataJson, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SiteOwnerPaymentsTable extends SiteOwnerPayments
    with TableInfo<$SiteOwnerPaymentsTable, SiteOwnerPayment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SiteOwnerPaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<String> lastSyncedAt = GeneratedColumn<String>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncErrorMeta =
      const VerificationMeta('lastSyncError');
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
      'last_sync_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contractorIdMeta =
      const VerificationMeta('contractorId');
  @override
  late final GeneratedColumn<String> contractorId = GeneratedColumn<String>(
      'contractor_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workSiteIdMeta =
      const VerificationMeta('workSiteId');
  @override
  late final GeneratedColumn<String> workSiteId = GeneratedColumn<String>(
      'work_site_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES work_sites (id)'));
  static const VerificationMeta _clientRequestIdMeta =
      const VerificationMeta('clientRequestId');
  @override
  late final GeneratedColumn<String> clientRequestId = GeneratedColumn<String>(
      'client_request_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _amountPaiseMeta =
      const VerificationMeta('amountPaise');
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
      'amount_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _paymentDateMeta =
      const VerificationMeta('paymentDate');
  @override
  late final GeneratedColumn<String> paymentDate = GeneratedColumn<String>(
      'payment_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentMethodMeta =
      const VerificationMeta('paymentMethod');
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
      'payment_method', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        syncStatus,
        serverVersion,
        lastSyncedAt,
        lastSyncError,
        id,
        contractorId,
        workSiteId,
        clientRequestId,
        amountPaise,
        paymentDate,
        paymentMethod,
        note,
        version,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'site_owner_payments';
  @override
  VerificationContext validateIntegrity(Insertable<SiteOwnerPayment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
          _lastSyncErrorMeta,
          lastSyncError.isAcceptableOrUnknown(
              data['last_sync_error']!, _lastSyncErrorMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
          _contractorIdMeta,
          contractorId.isAcceptableOrUnknown(
              data['contractor_id']!, _contractorIdMeta));
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('work_site_id')) {
      context.handle(
          _workSiteIdMeta,
          workSiteId.isAcceptableOrUnknown(
              data['work_site_id']!, _workSiteIdMeta));
    } else if (isInserting) {
      context.missing(_workSiteIdMeta);
    }
    if (data.containsKey('client_request_id')) {
      context.handle(
          _clientRequestIdMeta,
          clientRequestId.isAcceptableOrUnknown(
              data['client_request_id']!, _clientRequestIdMeta));
    } else if (isInserting) {
      context.missing(_clientRequestIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
          _amountPaiseMeta,
          amountPaise.isAcceptableOrUnknown(
              data['amount_paise']!, _amountPaiseMeta));
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('payment_date')) {
      context.handle(
          _paymentDateMeta,
          paymentDate.isAcceptableOrUnknown(
              data['payment_date']!, _paymentDateMeta));
    } else if (isInserting) {
      context.missing(_paymentDateMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
          _paymentMethodMeta,
          paymentMethod.isAcceptableOrUnknown(
              data['payment_method']!, _paymentMethodMeta));
    } else if (isInserting) {
      context.missing(_paymentMethodMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SiteOwnerPayment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SiteOwnerPayment(
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      lastSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_synced_at']),
      lastSyncError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_sync_error']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      contractorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contractor_id'])!,
      workSiteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}work_site_id'])!,
      clientRequestId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}client_request_id'])!,
      amountPaise: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_paise'])!,
      paymentDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_date'])!,
      paymentMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_method'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SiteOwnerPaymentsTable createAlias(String alias) {
    return $SiteOwnerPaymentsTable(attachedDatabase, alias);
  }
}

class SiteOwnerPayment extends DataClass
    implements Insertable<SiteOwnerPayment> {
  final String syncStatus;
  final int? serverVersion;
  final String? lastSyncedAt;
  final String? lastSyncError;
  final String id;
  final String contractorId;
  final String workSiteId;
  final String clientRequestId;
  final int amountPaise;
  final String paymentDate;
  final String paymentMethod;
  final String? note;
  final int version;
  final String createdAt;
  final String updatedAt;
  const SiteOwnerPayment(
      {required this.syncStatus,
      this.serverVersion,
      this.lastSyncedAt,
      this.lastSyncError,
      required this.id,
      required this.contractorId,
      required this.workSiteId,
      required this.clientRequestId,
      required this.amountPaise,
      required this.paymentDate,
      required this.paymentMethod,
      this.note,
      required this.version,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt);
    }
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    map['id'] = Variable<String>(id);
    map['contractor_id'] = Variable<String>(contractorId);
    map['work_site_id'] = Variable<String>(workSiteId);
    map['client_request_id'] = Variable<String>(clientRequestId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['payment_date'] = Variable<String>(paymentDate);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SiteOwnerPaymentsCompanion toCompanion(bool nullToAbsent) {
    return SiteOwnerPaymentsCompanion(
      syncStatus: Value(syncStatus),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      id: Value(id),
      contractorId: Value(contractorId),
      workSiteId: Value(workSiteId),
      clientRequestId: Value(clientRequestId),
      amountPaise: Value(amountPaise),
      paymentDate: Value(paymentDate),
      paymentMethod: Value(paymentMethod),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SiteOwnerPayment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SiteOwnerPayment(
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      lastSyncedAt: serializer.fromJson<String?>(json['lastSyncedAt']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      id: serializer.fromJson<String>(json['id']),
      contractorId: serializer.fromJson<String>(json['contractorId']),
      workSiteId: serializer.fromJson<String>(json['workSiteId']),
      clientRequestId: serializer.fromJson<String>(json['clientRequestId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      paymentDate: serializer.fromJson<String>(json['paymentDate']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      note: serializer.fromJson<String?>(json['note']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncStatus': serializer.toJson<String>(syncStatus),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'lastSyncedAt': serializer.toJson<String?>(lastSyncedAt),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'id': serializer.toJson<String>(id),
      'contractorId': serializer.toJson<String>(contractorId),
      'workSiteId': serializer.toJson<String>(workSiteId),
      'clientRequestId': serializer.toJson<String>(clientRequestId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'paymentDate': serializer.toJson<String>(paymentDate),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'note': serializer.toJson<String?>(note),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SiteOwnerPayment copyWith(
          {String? syncStatus,
          Value<int?> serverVersion = const Value.absent(),
          Value<String?> lastSyncedAt = const Value.absent(),
          Value<String?> lastSyncError = const Value.absent(),
          String? id,
          String? contractorId,
          String? workSiteId,
          String? clientRequestId,
          int? amountPaise,
          String? paymentDate,
          String? paymentMethod,
          Value<String?> note = const Value.absent(),
          int? version,
          String? createdAt,
          String? updatedAt}) =>
      SiteOwnerPayment(
        syncStatus: syncStatus ?? this.syncStatus,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        lastSyncError:
            lastSyncError.present ? lastSyncError.value : this.lastSyncError,
        id: id ?? this.id,
        contractorId: contractorId ?? this.contractorId,
        workSiteId: workSiteId ?? this.workSiteId,
        clientRequestId: clientRequestId ?? this.clientRequestId,
        amountPaise: amountPaise ?? this.amountPaise,
        paymentDate: paymentDate ?? this.paymentDate,
        paymentMethod: paymentMethod ?? this.paymentMethod,
        note: note.present ? note.value : this.note,
        version: version ?? this.version,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SiteOwnerPayment copyWithCompanion(SiteOwnerPaymentsCompanion data) {
    return SiteOwnerPayment(
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      workSiteId:
          data.workSiteId.present ? data.workSiteId.value : this.workSiteId,
      clientRequestId: data.clientRequestId.present
          ? data.clientRequestId.value
          : this.clientRequestId,
      amountPaise:
          data.amountPaise.present ? data.amountPaise.value : this.amountPaise,
      paymentDate:
          data.paymentDate.present ? data.paymentDate.value : this.paymentDate,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      note: data.note.present ? data.note.value : this.note,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SiteOwnerPayment(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workSiteId: $workSiteId, ')
          ..write('clientRequestId: $clientRequestId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      syncStatus,
      serverVersion,
      lastSyncedAt,
      lastSyncError,
      id,
      contractorId,
      workSiteId,
      clientRequestId,
      amountPaise,
      paymentDate,
      paymentMethod,
      note,
      version,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SiteOwnerPayment &&
          other.syncStatus == this.syncStatus &&
          other.serverVersion == this.serverVersion &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.lastSyncError == this.lastSyncError &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.workSiteId == this.workSiteId &&
          other.clientRequestId == this.clientRequestId &&
          other.amountPaise == this.amountPaise &&
          other.paymentDate == this.paymentDate &&
          other.paymentMethod == this.paymentMethod &&
          other.note == this.note &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SiteOwnerPaymentsCompanion extends UpdateCompanion<SiteOwnerPayment> {
  final Value<String> syncStatus;
  final Value<int?> serverVersion;
  final Value<String?> lastSyncedAt;
  final Value<String?> lastSyncError;
  final Value<String> id;
  final Value<String> contractorId;
  final Value<String> workSiteId;
  final Value<String> clientRequestId;
  final Value<int> amountPaise;
  final Value<String> paymentDate;
  final Value<String> paymentMethod;
  final Value<String?> note;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const SiteOwnerPaymentsCompanion({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.workSiteId = const Value.absent(),
    this.clientRequestId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.paymentDate = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.note = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SiteOwnerPaymentsCompanion.insert({
    this.syncStatus = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    required String id,
    required String contractorId,
    required String workSiteId,
    required String clientRequestId,
    required int amountPaise,
    required String paymentDate,
    required String paymentMethod,
    this.note = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        contractorId = Value(contractorId),
        workSiteId = Value(workSiteId),
        clientRequestId = Value(clientRequestId),
        amountPaise = Value(amountPaise),
        paymentDate = Value(paymentDate),
        paymentMethod = Value(paymentMethod),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<SiteOwnerPayment> custom({
    Expression<String>? syncStatus,
    Expression<int>? serverVersion,
    Expression<String>? lastSyncedAt,
    Expression<String>? lastSyncError,
    Expression<String>? id,
    Expression<String>? contractorId,
    Expression<String>? workSiteId,
    Expression<String>? clientRequestId,
    Expression<int>? amountPaise,
    Expression<String>? paymentDate,
    Expression<String>? paymentMethod,
    Expression<String>? note,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverVersion != null) 'server_version': serverVersion,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (workSiteId != null) 'work_site_id': workSiteId,
      if (clientRequestId != null) 'client_request_id': clientRequestId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (paymentDate != null) 'payment_date': paymentDate,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (note != null) 'note': note,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SiteOwnerPaymentsCompanion copyWith(
      {Value<String>? syncStatus,
      Value<int?>? serverVersion,
      Value<String?>? lastSyncedAt,
      Value<String?>? lastSyncError,
      Value<String>? id,
      Value<String>? contractorId,
      Value<String>? workSiteId,
      Value<String>? clientRequestId,
      Value<int>? amountPaise,
      Value<String>? paymentDate,
      Value<String>? paymentMethod,
      Value<String?>? note,
      Value<int>? version,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return SiteOwnerPaymentsCompanion(
      syncStatus: syncStatus ?? this.syncStatus,
      serverVersion: serverVersion ?? this.serverVersion,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      workSiteId: workSiteId ?? this.workSiteId,
      clientRequestId: clientRequestId ?? this.clientRequestId,
      amountPaise: amountPaise ?? this.amountPaise,
      paymentDate: paymentDate ?? this.paymentDate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      note: note ?? this.note,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(lastSyncedAt.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<String>(contractorId.value);
    }
    if (workSiteId.present) {
      map['work_site_id'] = Variable<String>(workSiteId.value);
    }
    if (clientRequestId.present) {
      map['client_request_id'] = Variable<String>(clientRequestId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (paymentDate.present) {
      map['payment_date'] = Variable<String>(paymentDate.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SiteOwnerPaymentsCompanion(')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('workSiteId: $workSiteId, ')
          ..write('clientRequestId: $clientRequestId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueEntriesTable extends SyncQueueEntries
    with TableInfo<$SyncQueueEntriesTable, SyncQueueEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clientMutationIdMeta =
      const VerificationMeta('clientMutationId');
  @override
  late final GeneratedColumn<String> clientMutationId = GeneratedColumn<String>(
      'client_mutation_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _targetTableMeta =
      const VerificationMeta('targetTable');
  @override
  late final GeneratedColumn<String> targetTable = GeneratedColumn<String>(
      'target_table', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _nextRetryAtMeta =
      const VerificationMeta('nextRetryAt');
  @override
  late final GeneratedColumn<String> nextRetryAt = GeneratedColumn<String>(
      'next_retry_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('queued'));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clientMutationId,
        targetTable,
        entityId,
        operation,
        payloadJson,
        attempts,
        nextRetryAt,
        status,
        lastError,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue_entries';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQueueEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('client_mutation_id')) {
      context.handle(
          _clientMutationIdMeta,
          clientMutationId.isAcceptableOrUnknown(
              data['client_mutation_id']!, _clientMutationIdMeta));
    } else if (isInserting) {
      context.missing(_clientMutationIdMeta);
    }
    if (data.containsKey('target_table')) {
      context.handle(
          _targetTableMeta,
          targetTable.isAcceptableOrUnknown(
              data['target_table']!, _targetTableMeta));
    } else if (isInserting) {
      context.missing(_targetTableMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
          _nextRetryAtMeta,
          nextRetryAt.isAcceptableOrUnknown(
              data['next_retry_at']!, _nextRetryAtMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      clientMutationId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}client_mutation_id'])!,
      targetTable: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_table'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      nextRetryAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}next_retry_at']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $SyncQueueEntriesTable createAlias(String alias) {
    return $SyncQueueEntriesTable(attachedDatabase, alias);
  }
}

class SyncQueueEntry extends DataClass implements Insertable<SyncQueueEntry> {
  final String id;
  final String clientMutationId;
  final String targetTable;
  final String entityId;
  final String operation;
  final String payloadJson;
  final int attempts;
  final String? nextRetryAt;
  final String status;
  final String? lastError;
  final String createdAt;
  const SyncQueueEntry(
      {required this.id,
      required this.clientMutationId,
      required this.targetTable,
      required this.entityId,
      required this.operation,
      required this.payloadJson,
      required this.attempts,
      this.nextRetryAt,
      required this.status,
      this.lastError,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['client_mutation_id'] = Variable<String>(clientMutationId);
    map['target_table'] = Variable<String>(targetTable);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<String>(nextRetryAt);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  SyncQueueEntriesCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueEntriesCompanion(
      id: Value(id),
      clientMutationId: Value(clientMutationId),
      targetTable: Value(targetTable),
      entityId: Value(entityId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      attempts: Value(attempts),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
      status: Value(status),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQueueEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueEntry(
      id: serializer.fromJson<String>(json['id']),
      clientMutationId: serializer.fromJson<String>(json['clientMutationId']),
      targetTable: serializer.fromJson<String>(json['targetTable']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      attempts: serializer.fromJson<int>(json['attempts']),
      nextRetryAt: serializer.fromJson<String?>(json['nextRetryAt']),
      status: serializer.fromJson<String>(json['status']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'clientMutationId': serializer.toJson<String>(clientMutationId),
      'targetTable': serializer.toJson<String>(targetTable),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'attempts': serializer.toJson<int>(attempts),
      'nextRetryAt': serializer.toJson<String?>(nextRetryAt),
      'status': serializer.toJson<String>(status),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  SyncQueueEntry copyWith(
          {String? id,
          String? clientMutationId,
          String? targetTable,
          String? entityId,
          String? operation,
          String? payloadJson,
          int? attempts,
          Value<String?> nextRetryAt = const Value.absent(),
          String? status,
          Value<String?> lastError = const Value.absent(),
          String? createdAt}) =>
      SyncQueueEntry(
        id: id ?? this.id,
        clientMutationId: clientMutationId ?? this.clientMutationId,
        targetTable: targetTable ?? this.targetTable,
        entityId: entityId ?? this.entityId,
        operation: operation ?? this.operation,
        payloadJson: payloadJson ?? this.payloadJson,
        attempts: attempts ?? this.attempts,
        nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
        status: status ?? this.status,
        lastError: lastError.present ? lastError.value : this.lastError,
        createdAt: createdAt ?? this.createdAt,
      );
  SyncQueueEntry copyWithCompanion(SyncQueueEntriesCompanion data) {
    return SyncQueueEntry(
      id: data.id.present ? data.id.value : this.id,
      clientMutationId: data.clientMutationId.present
          ? data.clientMutationId.value
          : this.clientMutationId,
      targetTable:
          data.targetTable.present ? data.targetTable.value : this.targetTable,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      nextRetryAt:
          data.nextRetryAt.present ? data.nextRetryAt.value : this.nextRetryAt,
      status: data.status.present ? data.status.value : this.status,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueEntry(')
          ..write('id: $id, ')
          ..write('clientMutationId: $clientMutationId, ')
          ..write('targetTable: $targetTable, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attempts: $attempts, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      clientMutationId,
      targetTable,
      entityId,
      operation,
      payloadJson,
      attempts,
      nextRetryAt,
      status,
      lastError,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueEntry &&
          other.id == this.id &&
          other.clientMutationId == this.clientMutationId &&
          other.targetTable == this.targetTable &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.attempts == this.attempts &&
          other.nextRetryAt == this.nextRetryAt &&
          other.status == this.status &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt);
}

class SyncQueueEntriesCompanion extends UpdateCompanion<SyncQueueEntry> {
  final Value<String> id;
  final Value<String> clientMutationId;
  final Value<String> targetTable;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<int> attempts;
  final Value<String?> nextRetryAt;
  final Value<String> status;
  final Value<String?> lastError;
  final Value<String> createdAt;
  final Value<int> rowid;
  const SyncQueueEntriesCompanion({
    this.id = const Value.absent(),
    this.clientMutationId = const Value.absent(),
    this.targetTable = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncQueueEntriesCompanion.insert({
    required String id,
    required String clientMutationId,
    required String targetTable,
    required String entityId,
    required String operation,
    required String payloadJson,
    this.attempts = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        clientMutationId = Value(clientMutationId),
        targetTable = Value(targetTable),
        entityId = Value(entityId),
        operation = Value(operation),
        payloadJson = Value(payloadJson),
        createdAt = Value(createdAt);
  static Insertable<SyncQueueEntry> custom({
    Expression<String>? id,
    Expression<String>? clientMutationId,
    Expression<String>? targetTable,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<int>? attempts,
    Expression<String>? nextRetryAt,
    Expression<String>? status,
    Expression<String>? lastError,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientMutationId != null) 'client_mutation_id': clientMutationId,
      if (targetTable != null) 'target_table': targetTable,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (attempts != null) 'attempts': attempts,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (status != null) 'status': status,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncQueueEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? clientMutationId,
      Value<String>? targetTable,
      Value<String>? entityId,
      Value<String>? operation,
      Value<String>? payloadJson,
      Value<int>? attempts,
      Value<String?>? nextRetryAt,
      Value<String>? status,
      Value<String?>? lastError,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return SyncQueueEntriesCompanion(
      id: id ?? this.id,
      clientMutationId: clientMutationId ?? this.clientMutationId,
      targetTable: targetTable ?? this.targetTable,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      attempts: attempts ?? this.attempts,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      status: status ?? this.status,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (clientMutationId.present) {
      map['client_mutation_id'] = Variable<String>(clientMutationId.value);
    }
    if (targetTable.present) {
      map['target_table'] = Variable<String>(targetTable.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<String>(nextRetryAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueEntriesCompanion(')
          ..write('id: $id, ')
          ..write('clientMutationId: $clientMutationId, ')
          ..write('targetTable: $targetTable, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attempts: $attempts, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncMetadataEntriesTable extends SyncMetadataEntries
    with TableInfo<$SyncMetadataEntriesTable, SyncMetadataEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMetadataEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _targetTableMeta =
      const VerificationMeta('targetTable');
  @override
  late final GeneratedColumn<String> targetTable = GeneratedColumn<String>(
      'target_table', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastPulledAtMeta =
      const VerificationMeta('lastPulledAt');
  @override
  late final GeneratedColumn<String> lastPulledAt = GeneratedColumn<String>(
      'last_pulled_at', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastPushSuccessAtMeta =
      const VerificationMeta('lastPushSuccessAt');
  @override
  late final GeneratedColumn<String> lastPushSuccessAt =
      GeneratedColumn<String>('last_push_success_at', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [targetTable, lastPulledAt, lastPushSuccessAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_metadata_entries';
  @override
  VerificationContext validateIntegrity(Insertable<SyncMetadataEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('target_table')) {
      context.handle(
          _targetTableMeta,
          targetTable.isAcceptableOrUnknown(
              data['target_table']!, _targetTableMeta));
    } else if (isInserting) {
      context.missing(_targetTableMeta);
    }
    if (data.containsKey('last_pulled_at')) {
      context.handle(
          _lastPulledAtMeta,
          lastPulledAt.isAcceptableOrUnknown(
              data['last_pulled_at']!, _lastPulledAtMeta));
    }
    if (data.containsKey('last_push_success_at')) {
      context.handle(
          _lastPushSuccessAtMeta,
          lastPushSuccessAt.isAcceptableOrUnknown(
              data['last_push_success_at']!, _lastPushSuccessAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {targetTable};
  @override
  SyncMetadataEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMetadataEntry(
      targetTable: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_table'])!,
      lastPulledAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_pulled_at']),
      lastPushSuccessAt: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_push_success_at']),
    );
  }

  @override
  $SyncMetadataEntriesTable createAlias(String alias) {
    return $SyncMetadataEntriesTable(attachedDatabase, alias);
  }
}

class SyncMetadataEntry extends DataClass
    implements Insertable<SyncMetadataEntry> {
  final String targetTable;
  final String? lastPulledAt;
  final String? lastPushSuccessAt;
  const SyncMetadataEntry(
      {required this.targetTable, this.lastPulledAt, this.lastPushSuccessAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['target_table'] = Variable<String>(targetTable);
    if (!nullToAbsent || lastPulledAt != null) {
      map['last_pulled_at'] = Variable<String>(lastPulledAt);
    }
    if (!nullToAbsent || lastPushSuccessAt != null) {
      map['last_push_success_at'] = Variable<String>(lastPushSuccessAt);
    }
    return map;
  }

  SyncMetadataEntriesCompanion toCompanion(bool nullToAbsent) {
    return SyncMetadataEntriesCompanion(
      targetTable: Value(targetTable),
      lastPulledAt: lastPulledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPulledAt),
      lastPushSuccessAt: lastPushSuccessAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPushSuccessAt),
    );
  }

  factory SyncMetadataEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMetadataEntry(
      targetTable: serializer.fromJson<String>(json['targetTable']),
      lastPulledAt: serializer.fromJson<String?>(json['lastPulledAt']),
      lastPushSuccessAt:
          serializer.fromJson<String?>(json['lastPushSuccessAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'targetTable': serializer.toJson<String>(targetTable),
      'lastPulledAt': serializer.toJson<String?>(lastPulledAt),
      'lastPushSuccessAt': serializer.toJson<String?>(lastPushSuccessAt),
    };
  }

  SyncMetadataEntry copyWith(
          {String? targetTable,
          Value<String?> lastPulledAt = const Value.absent(),
          Value<String?> lastPushSuccessAt = const Value.absent()}) =>
      SyncMetadataEntry(
        targetTable: targetTable ?? this.targetTable,
        lastPulledAt:
            lastPulledAt.present ? lastPulledAt.value : this.lastPulledAt,
        lastPushSuccessAt: lastPushSuccessAt.present
            ? lastPushSuccessAt.value
            : this.lastPushSuccessAt,
      );
  SyncMetadataEntry copyWithCompanion(SyncMetadataEntriesCompanion data) {
    return SyncMetadataEntry(
      targetTable:
          data.targetTable.present ? data.targetTable.value : this.targetTable,
      lastPulledAt: data.lastPulledAt.present
          ? data.lastPulledAt.value
          : this.lastPulledAt,
      lastPushSuccessAt: data.lastPushSuccessAt.present
          ? data.lastPushSuccessAt.value
          : this.lastPushSuccessAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataEntry(')
          ..write('targetTable: $targetTable, ')
          ..write('lastPulledAt: $lastPulledAt, ')
          ..write('lastPushSuccessAt: $lastPushSuccessAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(targetTable, lastPulledAt, lastPushSuccessAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMetadataEntry &&
          other.targetTable == this.targetTable &&
          other.lastPulledAt == this.lastPulledAt &&
          other.lastPushSuccessAt == this.lastPushSuccessAt);
}

class SyncMetadataEntriesCompanion extends UpdateCompanion<SyncMetadataEntry> {
  final Value<String> targetTable;
  final Value<String?> lastPulledAt;
  final Value<String?> lastPushSuccessAt;
  final Value<int> rowid;
  const SyncMetadataEntriesCompanion({
    this.targetTable = const Value.absent(),
    this.lastPulledAt = const Value.absent(),
    this.lastPushSuccessAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncMetadataEntriesCompanion.insert({
    required String targetTable,
    this.lastPulledAt = const Value.absent(),
    this.lastPushSuccessAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : targetTable = Value(targetTable);
  static Insertable<SyncMetadataEntry> custom({
    Expression<String>? targetTable,
    Expression<String>? lastPulledAt,
    Expression<String>? lastPushSuccessAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (targetTable != null) 'target_table': targetTable,
      if (lastPulledAt != null) 'last_pulled_at': lastPulledAt,
      if (lastPushSuccessAt != null) 'last_push_success_at': lastPushSuccessAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncMetadataEntriesCompanion copyWith(
      {Value<String>? targetTable,
      Value<String?>? lastPulledAt,
      Value<String?>? lastPushSuccessAt,
      Value<int>? rowid}) {
    return SyncMetadataEntriesCompanion(
      targetTable: targetTable ?? this.targetTable,
      lastPulledAt: lastPulledAt ?? this.lastPulledAt,
      lastPushSuccessAt: lastPushSuccessAt ?? this.lastPushSuccessAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (targetTable.present) {
      map['target_table'] = Variable<String>(targetTable.value);
    }
    if (lastPulledAt.present) {
      map['last_pulled_at'] = Variable<String>(lastPulledAt.value);
    }
    if (lastPushSuccessAt.present) {
      map['last_push_success_at'] = Variable<String>(lastPushSuccessAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataEntriesCompanion(')
          ..write('targetTable: $targetTable, ')
          ..write('lastPulledAt: $lastPulledAt, ')
          ..write('lastPushSuccessAt: $lastPushSuccessAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppPreferencesTable extends AppPreferences
    with TableInfo<$AppPreferencesTable, AppPreference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_preferences';
  @override
  VerificationContext validateIntegrity(Insertable<AppPreference> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppPreference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppPreference(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $AppPreferencesTable createAlias(String alias) {
    return $AppPreferencesTable(attachedDatabase, alias);
  }
}

class AppPreference extends DataClass implements Insertable<AppPreference> {
  final String key;
  final String value;
  const AppPreference({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppPreferencesCompanion toCompanion(bool nullToAbsent) {
    return AppPreferencesCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory AppPreference.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppPreference(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppPreference copyWith({String? key, String? value}) => AppPreference(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  AppPreference copyWithCompanion(AppPreferencesCompanion data) {
    return AppPreference(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppPreference(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppPreference &&
          other.key == this.key &&
          other.value == this.value);
}

class AppPreferencesCompanion extends UpdateCompanion<AppPreference> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppPreferencesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppPreferencesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<AppPreference> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppPreferencesCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return AppPreferencesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $WorkersTable workers = $WorkersTable(this);
  late final $WorkerRateHistoriesTable workerRateHistories =
      $WorkerRateHistoriesTable(this);
  late final $CustomersTable customers = $CustomersTable(this);
  late final $WorkSitesTable workSites = $WorkSitesTable(this);
  late final $SiteAssignmentsTable siteAssignments =
      $SiteAssignmentsTable(this);
  late final $AttendanceRecordsTable attendanceRecords =
      $AttendanceRecordsTable(this);
  late final $AttendanceAllocationsTable attendanceAllocations =
      $AttendanceAllocationsTable(this);
  late final $WorkerAdvancesTable workerAdvances = $WorkerAdvancesTable(this);
  late final $WeeklySettlementsTable weeklySettlements =
      $WeeklySettlementsTable(this);
  late final $WorkerPaymentsTable workerPayments = $WorkerPaymentsTable(this);
  late final $PaymentAllocationsTable paymentAllocations =
      $PaymentAllocationsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $SiteOwnerPaymentsTable siteOwnerPayments =
      $SiteOwnerPaymentsTable(this);
  late final $SyncQueueEntriesTable syncQueueEntries =
      $SyncQueueEntriesTable(this);
  late final $SyncMetadataEntriesTable syncMetadataEntries =
      $SyncMetadataEntriesTable(this);
  late final $AppPreferencesTable appPreferences = $AppPreferencesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        profiles,
        workers,
        workerRateHistories,
        customers,
        workSites,
        siteAssignments,
        attendanceRecords,
        attendanceAllocations,
        workerAdvances,
        weeklySettlements,
        workerPayments,
        paymentAllocations,
        auditLogs,
        siteOwnerPayments,
        syncQueueEntries,
        syncMetadataEntries,
        appPreferences
      ];
}

typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  Value<String> ownerName,
  Value<String> businessName,
  Value<String?> phone,
  Value<String> languageCode,
  Value<String> currencyCode,
  Value<String> halfDayMethod,
  Value<int> halfDayPercent,
  Value<int?> halfDayFixedPaise,
  Value<int> roundingUnitPaise,
  Value<int> settlementDay,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> ownerName,
  Value<String> businessName,
  Value<String?> phone,
  Value<String> languageCode,
  Value<String> currencyCode,
  Value<String> halfDayMethod,
  Value<int> halfDayPercent,
  Value<int?> halfDayFixedPaise,
  Value<int> roundingUnitPaise,
  Value<int> settlementDay,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ownerName => $composableBuilder(
      column: $table.ownerName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessName => $composableBuilder(
      column: $table.businessName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get languageCode => $composableBuilder(
      column: $table.languageCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get halfDayMethod => $composableBuilder(
      column: $table.halfDayMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get halfDayPercent => $composableBuilder(
      column: $table.halfDayPercent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get halfDayFixedPaise => $composableBuilder(
      column: $table.halfDayFixedPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get roundingUnitPaise => $composableBuilder(
      column: $table.roundingUnitPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get settlementDay => $composableBuilder(
      column: $table.settlementDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ownerName => $composableBuilder(
      column: $table.ownerName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessName => $composableBuilder(
      column: $table.businessName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get languageCode => $composableBuilder(
      column: $table.languageCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get halfDayMethod => $composableBuilder(
      column: $table.halfDayMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get halfDayPercent => $composableBuilder(
      column: $table.halfDayPercent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get halfDayFixedPaise => $composableBuilder(
      column: $table.halfDayFixedPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get roundingUnitPaise => $composableBuilder(
      column: $table.roundingUnitPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get settlementDay => $composableBuilder(
      column: $table.settlementDay,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get businessName => $composableBuilder(
      column: $table.businessName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
      column: $table.languageCode, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode, builder: (column) => column);

  GeneratedColumn<String> get halfDayMethod => $composableBuilder(
      column: $table.halfDayMethod, builder: (column) => column);

  GeneratedColumn<int> get halfDayPercent => $composableBuilder(
      column: $table.halfDayPercent, builder: (column) => column);

  GeneratedColumn<int> get halfDayFixedPaise => $composableBuilder(
      column: $table.halfDayFixedPaise, builder: (column) => column);

  GeneratedColumn<int> get roundingUnitPaise => $composableBuilder(
      column: $table.roundingUnitPaise, builder: (column) => column);

  GeneratedColumn<int> get settlementDay => $composableBuilder(
      column: $table.settlementDay, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProfilesTable,
    Profile,
    $$ProfilesTableFilterComposer,
    $$ProfilesTableOrderingComposer,
    $$ProfilesTableAnnotationComposer,
    $$ProfilesTableCreateCompanionBuilder,
    $$ProfilesTableUpdateCompanionBuilder,
    (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
    Profile,
    PrefetchHooks Function()> {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> ownerName = const Value.absent(),
            Value<String> businessName = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String> languageCode = const Value.absent(),
            Value<String> currencyCode = const Value.absent(),
            Value<String> halfDayMethod = const Value.absent(),
            Value<int> halfDayPercent = const Value.absent(),
            Value<int?> halfDayFixedPaise = const Value.absent(),
            Value<int> roundingUnitPaise = const Value.absent(),
            Value<int> settlementDay = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfilesCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            ownerName: ownerName,
            businessName: businessName,
            phone: phone,
            languageCode: languageCode,
            currencyCode: currencyCode,
            halfDayMethod: halfDayMethod,
            halfDayPercent: halfDayPercent,
            halfDayFixedPaise: halfDayFixedPaise,
            roundingUnitPaise: roundingUnitPaise,
            settlementDay: settlementDay,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            Value<String> ownerName = const Value.absent(),
            Value<String> businessName = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String> languageCode = const Value.absent(),
            Value<String> currencyCode = const Value.absent(),
            Value<String> halfDayMethod = const Value.absent(),
            Value<int> halfDayPercent = const Value.absent(),
            Value<int?> halfDayFixedPaise = const Value.absent(),
            Value<int> roundingUnitPaise = const Value.absent(),
            Value<int> settlementDay = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfilesCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            ownerName: ownerName,
            businessName: businessName,
            phone: phone,
            languageCode: languageCode,
            currencyCode: currencyCode,
            halfDayMethod: halfDayMethod,
            halfDayPercent: halfDayPercent,
            halfDayFixedPaise: halfDayFixedPaise,
            roundingUnitPaise: roundingUnitPaise,
            settlementDay: settlementDay,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ProfilesTable, Profile>(table),
                    BaseReferences<_$AppDatabase, $ProfilesTable, Profile>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ProfilesTable,
    Profile,
    $$ProfilesTableFilterComposer,
    $$ProfilesTableOrderingComposer,
    $$ProfilesTableAnnotationComposer,
    $$ProfilesTableCreateCompanionBuilder,
    $$ProfilesTableUpdateCompanionBuilder,
    (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
    Profile,
    PrefetchHooks Function()>;
typedef $$WorkersTableCreateCompanionBuilder = WorkersCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String workerCode,
  required String fullName,
  Value<String?> phone,
  required String workerType,
  required int customerRatePaise,
  required int workerRatePaise,
  required int commissionRatePaise,
  required String joinedDate,
  Value<bool> isActive,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$WorkersTableUpdateCompanionBuilder = WorkersCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> workerCode,
  Value<String> fullName,
  Value<String?> phone,
  Value<String> workerType,
  Value<int> customerRatePaise,
  Value<int> workerRatePaise,
  Value<int> commissionRatePaise,
  Value<String> joinedDate,
  Value<bool> isActive,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$WorkersTableReferences
    extends BaseReferences<_$AppDatabase, $WorkersTable, Worker> {
  $$WorkersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WorkerRateHistoriesTable, List<WorkerRateHistory>>
      _workerRateHistoriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workerRateHistories,
              aliasName: 'workers__id__worker_rate_histories__worker_id');

  $$WorkerRateHistoriesTableProcessedTableManager get workerRateHistoriesRefs {
    final manager = $$WorkerRateHistoriesTableTableManager(
            $_db, $_db.workerRateHistories)
        .filter((f) => f.workerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_workerRateHistoriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$SiteAssignmentsTable, List<SiteAssignment>>
      _siteAssignmentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.siteAssignments,
              aliasName: 'workers__id__site_assignments__worker_id');

  $$SiteAssignmentsTableProcessedTableManager get siteAssignmentsRefs {
    final manager = $$SiteAssignmentsTableTableManager(
            $_db, $_db.siteAssignments)
        .filter((f) => f.workerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_siteAssignmentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AttendanceRecordsTable, List<AttendanceRecord>>
      _attendanceRecordsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.attendanceRecords,
              aliasName: 'workers__id__attendance_records__worker_id');

  $$AttendanceRecordsTableProcessedTableManager get attendanceRecordsRefs {
    final manager = $$AttendanceRecordsTableTableManager(
            $_db, $_db.attendanceRecords)
        .filter((f) => f.workerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_attendanceRecordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AttendanceAllocationsTable,
      List<AttendanceAllocation>> _attendanceAllocationsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.attendanceAllocations,
          aliasName: 'workers__id__attendance_allocations__worker_id');

  $$AttendanceAllocationsTableProcessedTableManager
      get attendanceAllocationsRefs {
    final manager = $$AttendanceAllocationsTableTableManager(
            $_db, $_db.attendanceAllocations)
        .filter((f) => f.workerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_attendanceAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$WorkerAdvancesTable, List<WorkerAdvance>>
      _workerAdvancesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workerAdvances,
              aliasName: 'workers__id__worker_advances__worker_id');

  $$WorkerAdvancesTableProcessedTableManager get workerAdvancesRefs {
    final manager = $$WorkerAdvancesTableTableManager($_db, $_db.workerAdvances)
        .filter((f) => f.workerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_workerAdvancesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$WeeklySettlementsTable, List<WeeklySettlement>>
      _weeklySettlementsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.weeklySettlements,
              aliasName: 'workers__id__weekly_settlements__worker_id');

  $$WeeklySettlementsTableProcessedTableManager get weeklySettlementsRefs {
    final manager = $$WeeklySettlementsTableTableManager(
            $_db, $_db.weeklySettlements)
        .filter((f) => f.workerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_weeklySettlementsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$WorkerPaymentsTable, List<WorkerPayment>>
      _workerPaymentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workerPayments,
              aliasName: 'workers__id__worker_payments__worker_id');

  $$WorkerPaymentsTableProcessedTableManager get workerPaymentsRefs {
    final manager = $$WorkerPaymentsTableTableManager($_db, $_db.workerPayments)
        .filter((f) => f.workerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_workerPaymentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkersTableFilterComposer
    extends Composer<_$AppDatabase, $WorkersTable> {
  $$WorkersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workerCode => $composableBuilder(
      column: $table.workerCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workerType => $composableBuilder(
      column: $table.workerType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get joinedDate => $composableBuilder(
      column: $table.joinedDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> workerRateHistoriesRefs(
      Expression<bool> Function($$WorkerRateHistoriesTableFilterComposer f) f) {
    final $$WorkerRateHistoriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workerRateHistories,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerRateHistoriesTableFilterComposer(
              $db: $db,
              $table: $db.workerRateHistories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> siteAssignmentsRefs(
      Expression<bool> Function($$SiteAssignmentsTableFilterComposer f) f) {
    final $$SiteAssignmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.siteAssignments,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SiteAssignmentsTableFilterComposer(
              $db: $db,
              $table: $db.siteAssignments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> attendanceRecordsRefs(
      Expression<bool> Function($$AttendanceRecordsTableFilterComposer f) f) {
    final $$AttendanceRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attendanceRecords,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttendanceRecordsTableFilterComposer(
              $db: $db,
              $table: $db.attendanceRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> attendanceAllocationsRefs(
      Expression<bool> Function($$AttendanceAllocationsTableFilterComposer f)
          f) {
    final $$AttendanceAllocationsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceAllocations,
            getReferencedColumn: (t) => t.workerId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceAllocationsTableFilterComposer(
                  $db: $db,
                  $table: $db.attendanceAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> workerAdvancesRefs(
      Expression<bool> Function($$WorkerAdvancesTableFilterComposer f) f) {
    final $$WorkerAdvancesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workerAdvances,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerAdvancesTableFilterComposer(
              $db: $db,
              $table: $db.workerAdvances,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> weeklySettlementsRefs(
      Expression<bool> Function($$WeeklySettlementsTableFilterComposer f) f) {
    final $$WeeklySettlementsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.weeklySettlements,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WeeklySettlementsTableFilterComposer(
              $db: $db,
              $table: $db.weeklySettlements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> workerPaymentsRefs(
      Expression<bool> Function($$WorkerPaymentsTableFilterComposer f) f) {
    final $$WorkerPaymentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workerPayments,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerPaymentsTableFilterComposer(
              $db: $db,
              $table: $db.workerPayments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkersTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkersTable> {
  $$WorkersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workerCode => $composableBuilder(
      column: $table.workerCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workerType => $composableBuilder(
      column: $table.workerType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get joinedDate => $composableBuilder(
      column: $table.joinedDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$WorkersTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkersTable> {
  $$WorkersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get workerCode => $composableBuilder(
      column: $table.workerCode, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get workerType => $composableBuilder(
      column: $table.workerType, builder: (column) => column);

  GeneratedColumn<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise, builder: (column) => column);

  GeneratedColumn<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise, builder: (column) => column);

  GeneratedColumn<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise, builder: (column) => column);

  GeneratedColumn<String> get joinedDate => $composableBuilder(
      column: $table.joinedDate, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> workerRateHistoriesRefs<T extends Object>(
      Expression<T> Function($$WorkerRateHistoriesTableAnnotationComposer a)
          f) {
    final $$WorkerRateHistoriesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.workerRateHistories,
            getReferencedColumn: (t) => t.workerId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WorkerRateHistoriesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.workerRateHistories,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> siteAssignmentsRefs<T extends Object>(
      Expression<T> Function($$SiteAssignmentsTableAnnotationComposer a) f) {
    final $$SiteAssignmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.siteAssignments,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SiteAssignmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.siteAssignments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> attendanceRecordsRefs<T extends Object>(
      Expression<T> Function($$AttendanceRecordsTableAnnotationComposer a) f) {
    final $$AttendanceRecordsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceRecords,
            getReferencedColumn: (t) => t.workerId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceRecordsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.attendanceRecords,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> attendanceAllocationsRefs<T extends Object>(
      Expression<T> Function($$AttendanceAllocationsTableAnnotationComposer a)
          f) {
    final $$AttendanceAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceAllocations,
            getReferencedColumn: (t) => t.workerId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.attendanceAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> workerAdvancesRefs<T extends Object>(
      Expression<T> Function($$WorkerAdvancesTableAnnotationComposer a) f) {
    final $$WorkerAdvancesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workerAdvances,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerAdvancesTableAnnotationComposer(
              $db: $db,
              $table: $db.workerAdvances,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> weeklySettlementsRefs<T extends Object>(
      Expression<T> Function($$WeeklySettlementsTableAnnotationComposer a) f) {
    final $$WeeklySettlementsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.weeklySettlements,
            getReferencedColumn: (t) => t.workerId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WeeklySettlementsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.weeklySettlements,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> workerPaymentsRefs<T extends Object>(
      Expression<T> Function($$WorkerPaymentsTableAnnotationComposer a) f) {
    final $$WorkerPaymentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workerPayments,
        getReferencedColumn: (t) => t.workerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerPaymentsTableAnnotationComposer(
              $db: $db,
              $table: $db.workerPayments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkersTable,
    Worker,
    $$WorkersTableFilterComposer,
    $$WorkersTableOrderingComposer,
    $$WorkersTableAnnotationComposer,
    $$WorkersTableCreateCompanionBuilder,
    $$WorkersTableUpdateCompanionBuilder,
    (Worker, $$WorkersTableReferences),
    Worker,
    PrefetchHooks Function(
        {bool workerRateHistoriesRefs,
        bool siteAssignmentsRefs,
        bool attendanceRecordsRefs,
        bool attendanceAllocationsRefs,
        bool workerAdvancesRefs,
        bool weeklySettlementsRefs,
        bool workerPaymentsRefs})> {
  $$WorkersTableTableManager(_$AppDatabase db, $WorkersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> workerCode = const Value.absent(),
            Value<String> fullName = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String> workerType = const Value.absent(),
            Value<int> customerRatePaise = const Value.absent(),
            Value<int> workerRatePaise = const Value.absent(),
            Value<int> commissionRatePaise = const Value.absent(),
            Value<String> joinedDate = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkersCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerCode: workerCode,
            fullName: fullName,
            phone: phone,
            workerType: workerType,
            customerRatePaise: customerRatePaise,
            workerRatePaise: workerRatePaise,
            commissionRatePaise: commissionRatePaise,
            joinedDate: joinedDate,
            isActive: isActive,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String workerCode,
            required String fullName,
            Value<String?> phone = const Value.absent(),
            required String workerType,
            required int customerRatePaise,
            required int workerRatePaise,
            required int commissionRatePaise,
            required String joinedDate,
            Value<bool> isActive = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkersCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerCode: workerCode,
            fullName: fullName,
            phone: phone,
            workerType: workerType,
            customerRatePaise: customerRatePaise,
            workerRatePaise: workerRatePaise,
            commissionRatePaise: commissionRatePaise,
            joinedDate: joinedDate,
            isActive: isActive,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WorkersTable, Worker>(table),
                    $$WorkersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workerRateHistoriesRefs = false,
              siteAssignmentsRefs = false,
              attendanceRecordsRefs = false,
              attendanceAllocationsRefs = false,
              workerAdvancesRefs = false,
              weeklySettlementsRefs = false,
              workerPaymentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (workerRateHistoriesRefs) db.workerRateHistories,
                if (siteAssignmentsRefs) db.siteAssignments,
                if (attendanceRecordsRefs) db.attendanceRecords,
                if (attendanceAllocationsRefs) db.attendanceAllocations,
                if (workerAdvancesRefs) db.workerAdvances,
                if (weeklySettlementsRefs) db.weeklySettlements,
                if (workerPaymentsRefs) db.workerPayments
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workerRateHistoriesRefs)
                    await $_getPrefetchedDataByColumns<Worker, $WorkersTable,
                            WorkerRateHistory, $WorkerRateHistoriesTable>(
                        currentTable: table,
                        referencedTable: $$WorkersTableReferences
                            ._workerRateHistoriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkersTableReferences(db, table, p0)
                                .workerRateHistoriesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'worker_id',
                        typedResults: items),
                  if (siteAssignmentsRefs)
                    await $_getPrefetchedDataByColumns<Worker, $WorkersTable,
                            SiteAssignment, $SiteAssignmentsTable>(
                        currentTable: table,
                        referencedTable: $$WorkersTableReferences
                            ._siteAssignmentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkersTableReferences(db, table, p0)
                                .siteAssignmentsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'worker_id',
                        typedResults: items),
                  if (attendanceRecordsRefs)
                    await $_getPrefetchedDataByColumns<Worker, $WorkersTable,
                            AttendanceRecord, $AttendanceRecordsTable>(
                        currentTable: table,
                        referencedTable: $$WorkersTableReferences
                            ._attendanceRecordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkersTableReferences(db, table, p0)
                                .attendanceRecordsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'worker_id',
                        typedResults: items),
                  if (attendanceAllocationsRefs)
                    await $_getPrefetchedDataByColumns<Worker, $WorkersTable,
                            AttendanceAllocation, $AttendanceAllocationsTable>(
                        currentTable: table,
                        referencedTable: $$WorkersTableReferences
                            ._attendanceAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkersTableReferences(db, table, p0)
                                .attendanceAllocationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'worker_id',
                        typedResults: items),
                  if (workerAdvancesRefs)
                    await $_getPrefetchedDataByColumns<Worker, $WorkersTable,
                            WorkerAdvance, $WorkerAdvancesTable>(
                        currentTable: table,
                        referencedTable: $$WorkersTableReferences
                            ._workerAdvancesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkersTableReferences(db, table, p0)
                                .workerAdvancesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'worker_id',
                        typedResults: items),
                  if (weeklySettlementsRefs)
                    await $_getPrefetchedDataByColumns<Worker, $WorkersTable,
                            WeeklySettlement, $WeeklySettlementsTable>(
                        currentTable: table,
                        referencedTable: $$WorkersTableReferences
                            ._weeklySettlementsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkersTableReferences(db, table, p0)
                                .weeklySettlementsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'worker_id',
                        typedResults: items),
                  if (workerPaymentsRefs)
                    await $_getPrefetchedDataByColumns<Worker, $WorkersTable,
                            WorkerPayment, $WorkerPaymentsTable>(
                        currentTable: table,
                        referencedTable: $$WorkersTableReferences
                            ._workerPaymentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkersTableReferences(db, table, p0)
                                .workerPaymentsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'worker_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkersTable,
    Worker,
    $$WorkersTableFilterComposer,
    $$WorkersTableOrderingComposer,
    $$WorkersTableAnnotationComposer,
    $$WorkersTableCreateCompanionBuilder,
    $$WorkersTableUpdateCompanionBuilder,
    (Worker, $$WorkersTableReferences),
    Worker,
    PrefetchHooks Function(
        {bool workerRateHistoriesRefs,
        bool siteAssignmentsRefs,
        bool attendanceRecordsRefs,
        bool attendanceAllocationsRefs,
        bool workerAdvancesRefs,
        bool weeklySettlementsRefs,
        bool workerPaymentsRefs})>;
typedef $$WorkerRateHistoriesTableCreateCompanionBuilder
    = WorkerRateHistoriesCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String workerId,
  required int customerRatePaise,
  required int workerRatePaise,
  required int commissionRatePaise,
  required String effectiveFrom,
  Value<String?> reason,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$WorkerRateHistoriesTableUpdateCompanionBuilder
    = WorkerRateHistoriesCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> workerId,
  Value<int> customerRatePaise,
  Value<int> workerRatePaise,
  Value<int> commissionRatePaise,
  Value<String> effectiveFrom,
  Value<String?> reason,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$WorkerRateHistoriesTableReferences extends BaseReferences<
    _$AppDatabase, $WorkerRateHistoriesTable, WorkerRateHistory> {
  $$WorkerRateHistoriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkersTable _workerIdTable(_$AppDatabase db) =>
      db.workers.createAlias('worker_rate_histories__worker_id__workers__id');

  $$WorkersTableProcessedTableManager get workerId {
    final $_column = $_itemColumn<String>('worker_id')!;

    final manager = $$WorkersTableTableManager($_db, $_db.workers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$WorkerRateHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkerRateHistoriesTable> {
  $$WorkerRateHistoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get effectiveFrom => $composableBuilder(
      column: $table.effectiveFrom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkersTableFilterComposer get workerId {
    final $$WorkersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableFilterComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkerRateHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkerRateHistoriesTable> {
  $$WorkerRateHistoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get effectiveFrom => $composableBuilder(
      column: $table.effectiveFrom,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkersTableOrderingComposer get workerId {
    final $$WorkersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableOrderingComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkerRateHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkerRateHistoriesTable> {
  $$WorkerRateHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise, builder: (column) => column);

  GeneratedColumn<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise, builder: (column) => column);

  GeneratedColumn<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise, builder: (column) => column);

  GeneratedColumn<String> get effectiveFrom => $composableBuilder(
      column: $table.effectiveFrom, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkersTableAnnotationComposer get workerId {
    final $$WorkersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableAnnotationComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkerRateHistoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkerRateHistoriesTable,
    WorkerRateHistory,
    $$WorkerRateHistoriesTableFilterComposer,
    $$WorkerRateHistoriesTableOrderingComposer,
    $$WorkerRateHistoriesTableAnnotationComposer,
    $$WorkerRateHistoriesTableCreateCompanionBuilder,
    $$WorkerRateHistoriesTableUpdateCompanionBuilder,
    (WorkerRateHistory, $$WorkerRateHistoriesTableReferences),
    WorkerRateHistory,
    PrefetchHooks Function({bool workerId})> {
  $$WorkerRateHistoriesTableTableManager(
      _$AppDatabase db, $WorkerRateHistoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkerRateHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkerRateHistoriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkerRateHistoriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> workerId = const Value.absent(),
            Value<int> customerRatePaise = const Value.absent(),
            Value<int> workerRatePaise = const Value.absent(),
            Value<int> commissionRatePaise = const Value.absent(),
            Value<String> effectiveFrom = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkerRateHistoriesCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            customerRatePaise: customerRatePaise,
            workerRatePaise: workerRatePaise,
            commissionRatePaise: commissionRatePaise,
            effectiveFrom: effectiveFrom,
            reason: reason,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String workerId,
            required int customerRatePaise,
            required int workerRatePaise,
            required int commissionRatePaise,
            required String effectiveFrom,
            Value<String?> reason = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkerRateHistoriesCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            customerRatePaise: customerRatePaise,
            workerRatePaise: workerRatePaise,
            commissionRatePaise: commissionRatePaise,
            effectiveFrom: effectiveFrom,
            reason: reason,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WorkerRateHistoriesTable, WorkerRateHistory>(
                        table),
                    $$WorkerRateHistoriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({workerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workerId,
                    referencedTable:
                        $$WorkerRateHistoriesTableReferences._workerIdTable(db),
                    referencedColumn: $$WorkerRateHistoriesTableReferences
                        ._workerIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$WorkerRateHistoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkerRateHistoriesTable,
    WorkerRateHistory,
    $$WorkerRateHistoriesTableFilterComposer,
    $$WorkerRateHistoriesTableOrderingComposer,
    $$WorkerRateHistoriesTableAnnotationComposer,
    $$WorkerRateHistoriesTableCreateCompanionBuilder,
    $$WorkerRateHistoriesTableUpdateCompanionBuilder,
    (WorkerRateHistory, $$WorkerRateHistoriesTableReferences),
    WorkerRateHistory,
    PrefetchHooks Function({bool workerId})>;
typedef $$CustomersTableCreateCompanionBuilder = CustomersCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String fullName,
  Value<String?> phone,
  Value<String?> address,
  Value<String?> notes,
  Value<bool> isActive,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$CustomersTableUpdateCompanionBuilder = CustomersCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> fullName,
  Value<String?> phone,
  Value<String?> address,
  Value<String?> notes,
  Value<bool> isActive,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$CustomersTableReferences
    extends BaseReferences<_$AppDatabase, $CustomersTable, Customer> {
  $$CustomersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WorkSitesTable, List<WorkSite>>
      _workSitesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workSites,
              aliasName: 'customers__id__work_sites__customer_id');

  $$WorkSitesTableProcessedTableManager get workSitesRefs {
    final manager = $$WorkSitesTableTableManager($_db, $_db.workSites)
        .filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_workSitesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CustomersTableFilterComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> workSitesRefs(
      Expression<bool> Function($$WorkSitesTableFilterComposer f) f) {
    final $$WorkSitesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.customerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableFilterComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CustomersTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CustomersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> workSitesRefs<T extends Object>(
      Expression<T> Function($$WorkSitesTableAnnotationComposer a) f) {
    final $$WorkSitesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.customerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableAnnotationComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CustomersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CustomersTable,
    Customer,
    $$CustomersTableFilterComposer,
    $$CustomersTableOrderingComposer,
    $$CustomersTableAnnotationComposer,
    $$CustomersTableCreateCompanionBuilder,
    $$CustomersTableUpdateCompanionBuilder,
    (Customer, $$CustomersTableReferences),
    Customer,
    PrefetchHooks Function({bool workSitesRefs})> {
  $$CustomersTableTableManager(_$AppDatabase db, $CustomersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> fullName = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CustomersCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            fullName: fullName,
            phone: phone,
            address: address,
            notes: notes,
            isActive: isActive,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String fullName,
            Value<String?> phone = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CustomersCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            fullName: fullName,
            phone: phone,
            address: address,
            notes: notes,
            isActive: isActive,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CustomersTable, Customer>(table),
                    $$CustomersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({workSitesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (workSitesRefs) db.workSites],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workSitesRefs)
                    await $_getPrefetchedDataByColumns<Customer,
                            $CustomersTable, WorkSite, $WorkSitesTable>(
                        currentTable: table,
                        referencedTable:
                            $$CustomersTableReferences._workSitesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CustomersTableReferences(db, table, p0)
                                .workSitesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'customer_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CustomersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CustomersTable,
    Customer,
    $$CustomersTableFilterComposer,
    $$CustomersTableOrderingComposer,
    $$CustomersTableAnnotationComposer,
    $$CustomersTableCreateCompanionBuilder,
    $$CustomersTableUpdateCompanionBuilder,
    (Customer, $$CustomersTableReferences),
    Customer,
    PrefetchHooks Function({bool workSitesRefs})>;
typedef $$WorkSitesTableCreateCompanionBuilder = WorkSitesCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String customerId,
  required String siteName,
  Value<String?> address,
  required String startDate,
  Value<String?> endDate,
  Value<String> status,
  Value<int?> overrideCustomerRatePaise,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$WorkSitesTableUpdateCompanionBuilder = WorkSitesCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> customerId,
  Value<String> siteName,
  Value<String?> address,
  Value<String> startDate,
  Value<String?> endDate,
  Value<String> status,
  Value<int?> overrideCustomerRatePaise,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$WorkSitesTableReferences
    extends BaseReferences<_$AppDatabase, $WorkSitesTable, WorkSite> {
  $$WorkSitesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('work_sites__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager($_db, $_db.customers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$SiteAssignmentsTable, List<SiteAssignment>>
      _siteAssignmentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.siteAssignments,
              aliasName: 'work_sites__id__site_assignments__work_site_id');

  $$SiteAssignmentsTableProcessedTableManager get siteAssignmentsRefs {
    final manager = $$SiteAssignmentsTableTableManager(
            $_db, $_db.siteAssignments)
        .filter((f) => f.workSiteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_siteAssignmentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AttendanceAllocationsTable,
      List<AttendanceAllocation>> _attendanceAllocationsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.attendanceAllocations,
          aliasName: 'work_sites__id__attendance_allocations__work_site_id');

  $$AttendanceAllocationsTableProcessedTableManager
      get attendanceAllocationsRefs {
    final manager = $$AttendanceAllocationsTableTableManager(
            $_db, $_db.attendanceAllocations)
        .filter((f) => f.workSiteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_attendanceAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$SiteOwnerPaymentsTable, List<SiteOwnerPayment>>
      _siteOwnerPaymentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.siteOwnerPayments,
              aliasName: 'work_sites__id__site_owner_payments__work_site_id');

  $$SiteOwnerPaymentsTableProcessedTableManager get siteOwnerPaymentsRefs {
    final manager = $$SiteOwnerPaymentsTableTableManager(
            $_db, $_db.siteOwnerPayments)
        .filter((f) => f.workSiteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_siteOwnerPaymentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkSitesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkSitesTable> {
  $$WorkSitesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get siteName => $composableBuilder(
      column: $table.siteName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get overrideCustomerRatePaise => $composableBuilder(
      column: $table.overrideCustomerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.customerId,
        referencedTable: $db.customers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CustomersTableFilterComposer(
              $db: $db,
              $table: $db.customers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> siteAssignmentsRefs(
      Expression<bool> Function($$SiteAssignmentsTableFilterComposer f) f) {
    final $$SiteAssignmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.siteAssignments,
        getReferencedColumn: (t) => t.workSiteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SiteAssignmentsTableFilterComposer(
              $db: $db,
              $table: $db.siteAssignments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> attendanceAllocationsRefs(
      Expression<bool> Function($$AttendanceAllocationsTableFilterComposer f)
          f) {
    final $$AttendanceAllocationsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceAllocations,
            getReferencedColumn: (t) => t.workSiteId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceAllocationsTableFilterComposer(
                  $db: $db,
                  $table: $db.attendanceAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> siteOwnerPaymentsRefs(
      Expression<bool> Function($$SiteOwnerPaymentsTableFilterComposer f) f) {
    final $$SiteOwnerPaymentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.siteOwnerPayments,
        getReferencedColumn: (t) => t.workSiteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SiteOwnerPaymentsTableFilterComposer(
              $db: $db,
              $table: $db.siteOwnerPayments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkSitesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkSitesTable> {
  $$WorkSitesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get siteName => $composableBuilder(
      column: $table.siteName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get overrideCustomerRatePaise => $composableBuilder(
      column: $table.overrideCustomerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.customerId,
        referencedTable: $db.customers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CustomersTableOrderingComposer(
              $db: $db,
              $table: $db.customers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkSitesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkSitesTable> {
  $$WorkSitesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get siteName =>
      $composableBuilder(column: $table.siteName, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get overrideCustomerRatePaise => $composableBuilder(
      column: $table.overrideCustomerRatePaise, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.customerId,
        referencedTable: $db.customers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CustomersTableAnnotationComposer(
              $db: $db,
              $table: $db.customers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> siteAssignmentsRefs<T extends Object>(
      Expression<T> Function($$SiteAssignmentsTableAnnotationComposer a) f) {
    final $$SiteAssignmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.siteAssignments,
        getReferencedColumn: (t) => t.workSiteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SiteAssignmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.siteAssignments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> attendanceAllocationsRefs<T extends Object>(
      Expression<T> Function($$AttendanceAllocationsTableAnnotationComposer a)
          f) {
    final $$AttendanceAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceAllocations,
            getReferencedColumn: (t) => t.workSiteId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.attendanceAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> siteOwnerPaymentsRefs<T extends Object>(
      Expression<T> Function($$SiteOwnerPaymentsTableAnnotationComposer a) f) {
    final $$SiteOwnerPaymentsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.siteOwnerPayments,
            getReferencedColumn: (t) => t.workSiteId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$SiteOwnerPaymentsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.siteOwnerPayments,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$WorkSitesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkSitesTable,
    WorkSite,
    $$WorkSitesTableFilterComposer,
    $$WorkSitesTableOrderingComposer,
    $$WorkSitesTableAnnotationComposer,
    $$WorkSitesTableCreateCompanionBuilder,
    $$WorkSitesTableUpdateCompanionBuilder,
    (WorkSite, $$WorkSitesTableReferences),
    WorkSite,
    PrefetchHooks Function(
        {bool customerId,
        bool siteAssignmentsRefs,
        bool attendanceAllocationsRefs,
        bool siteOwnerPaymentsRefs})> {
  $$WorkSitesTableTableManager(_$AppDatabase db, $WorkSitesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkSitesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkSitesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkSitesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> customerId = const Value.absent(),
            Value<String> siteName = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String> startDate = const Value.absent(),
            Value<String?> endDate = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int?> overrideCustomerRatePaise = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkSitesCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            customerId: customerId,
            siteName: siteName,
            address: address,
            startDate: startDate,
            endDate: endDate,
            status: status,
            overrideCustomerRatePaise: overrideCustomerRatePaise,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String customerId,
            required String siteName,
            Value<String?> address = const Value.absent(),
            required String startDate,
            Value<String?> endDate = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int?> overrideCustomerRatePaise = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkSitesCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            customerId: customerId,
            siteName: siteName,
            address: address,
            startDate: startDate,
            endDate: endDate,
            status: status,
            overrideCustomerRatePaise: overrideCustomerRatePaise,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WorkSitesTable, WorkSite>(table),
                    $$WorkSitesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {customerId = false,
              siteAssignmentsRefs = false,
              attendanceAllocationsRefs = false,
              siteOwnerPaymentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (siteAssignmentsRefs) db.siteAssignments,
                if (attendanceAllocationsRefs) db.attendanceAllocations,
                if (siteOwnerPaymentsRefs) db.siteOwnerPayments
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (customerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.customerId,
                    referencedTable:
                        $$WorkSitesTableReferences._customerIdTable(db),
                    referencedColumn:
                        $$WorkSitesTableReferences._customerIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (siteAssignmentsRefs)
                    await $_getPrefetchedDataByColumns<
                            WorkSite,
                            $WorkSitesTable,
                            SiteAssignment,
                            $SiteAssignmentsTable>(
                        currentTable: table,
                        referencedTable: $$WorkSitesTableReferences
                            ._siteAssignmentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkSitesTableReferences(db, table, p0)
                                .siteAssignmentsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'work_site_id',
                        typedResults: items),
                  if (attendanceAllocationsRefs)
                    await $_getPrefetchedDataByColumns<
                            WorkSite,
                            $WorkSitesTable,
                            AttendanceAllocation,
                            $AttendanceAllocationsTable>(
                        currentTable: table,
                        referencedTable: $$WorkSitesTableReferences
                            ._attendanceAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkSitesTableReferences(db, table, p0)
                                .attendanceAllocationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'work_site_id',
                        typedResults: items),
                  if (siteOwnerPaymentsRefs)
                    await $_getPrefetchedDataByColumns<
                            WorkSite,
                            $WorkSitesTable,
                            SiteOwnerPayment,
                            $SiteOwnerPaymentsTable>(
                        currentTable: table,
                        referencedTable: $$WorkSitesTableReferences
                            ._siteOwnerPaymentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkSitesTableReferences(db, table, p0)
                                .siteOwnerPaymentsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'work_site_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkSitesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkSitesTable,
    WorkSite,
    $$WorkSitesTableFilterComposer,
    $$WorkSitesTableOrderingComposer,
    $$WorkSitesTableAnnotationComposer,
    $$WorkSitesTableCreateCompanionBuilder,
    $$WorkSitesTableUpdateCompanionBuilder,
    (WorkSite, $$WorkSitesTableReferences),
    WorkSite,
    PrefetchHooks Function(
        {bool customerId,
        bool siteAssignmentsRefs,
        bool attendanceAllocationsRefs,
        bool siteOwnerPaymentsRefs})>;
typedef $$SiteAssignmentsTableCreateCompanionBuilder = SiteAssignmentsCompanion
    Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String workSiteId,
  required String workerId,
  required String assignmentDate,
  required String shiftSlot,
  required int plannedFractionBp,
  Value<int?> overrideCustomerRatePaise,
  Value<int?> overrideWorkerRatePaise,
  Value<bool> isActive,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$SiteAssignmentsTableUpdateCompanionBuilder = SiteAssignmentsCompanion
    Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> workSiteId,
  Value<String> workerId,
  Value<String> assignmentDate,
  Value<String> shiftSlot,
  Value<int> plannedFractionBp,
  Value<int?> overrideCustomerRatePaise,
  Value<int?> overrideWorkerRatePaise,
  Value<bool> isActive,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$SiteAssignmentsTableReferences extends BaseReferences<
    _$AppDatabase, $SiteAssignmentsTable, SiteAssignment> {
  $$SiteAssignmentsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkSitesTable _workSiteIdTable(_$AppDatabase db) => db.workSites
      .createAlias('site_assignments__work_site_id__work_sites__id');

  $$WorkSitesTableProcessedTableManager get workSiteId {
    final $_column = $_itemColumn<String>('work_site_id')!;

    final manager = $$WorkSitesTableTableManager($_db, $_db.workSites)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workSiteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WorkersTable _workerIdTable(_$AppDatabase db) =>
      db.workers.createAlias('site_assignments__worker_id__workers__id');

  $$WorkersTableProcessedTableManager get workerId {
    final $_column = $_itemColumn<String>('worker_id')!;

    final manager = $$WorkersTableTableManager($_db, $_db.workers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AttendanceAllocationsTable,
      List<AttendanceAllocation>> _attendanceAllocationsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.attendanceAllocations,
          aliasName:
              'site_assignments__id__attendance_allocations__site_assignment_id');

  $$AttendanceAllocationsTableProcessedTableManager
      get attendanceAllocationsRefs {
    final manager = $$AttendanceAllocationsTableTableManager(
            $_db, $_db.attendanceAllocations)
        .filter((f) =>
            f.siteAssignmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_attendanceAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SiteAssignmentsTableFilterComposer
    extends Composer<_$AppDatabase, $SiteAssignmentsTable> {
  $$SiteAssignmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get assignmentDate => $composableBuilder(
      column: $table.assignmentDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get shiftSlot => $composableBuilder(
      column: $table.shiftSlot, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get plannedFractionBp => $composableBuilder(
      column: $table.plannedFractionBp,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get overrideCustomerRatePaise => $composableBuilder(
      column: $table.overrideCustomerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get overrideWorkerRatePaise => $composableBuilder(
      column: $table.overrideWorkerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkSitesTableFilterComposer get workSiteId {
    final $$WorkSitesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableFilterComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkersTableFilterComposer get workerId {
    final $$WorkersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableFilterComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> attendanceAllocationsRefs(
      Expression<bool> Function($$AttendanceAllocationsTableFilterComposer f)
          f) {
    final $$AttendanceAllocationsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceAllocations,
            getReferencedColumn: (t) => t.siteAssignmentId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceAllocationsTableFilterComposer(
                  $db: $db,
                  $table: $db.attendanceAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$SiteAssignmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SiteAssignmentsTable> {
  $$SiteAssignmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get assignmentDate => $composableBuilder(
      column: $table.assignmentDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get shiftSlot => $composableBuilder(
      column: $table.shiftSlot, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get plannedFractionBp => $composableBuilder(
      column: $table.plannedFractionBp,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get overrideCustomerRatePaise => $composableBuilder(
      column: $table.overrideCustomerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get overrideWorkerRatePaise => $composableBuilder(
      column: $table.overrideWorkerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkSitesTableOrderingComposer get workSiteId {
    final $$WorkSitesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableOrderingComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkersTableOrderingComposer get workerId {
    final $$WorkersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableOrderingComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SiteAssignmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SiteAssignmentsTable> {
  $$SiteAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get assignmentDate => $composableBuilder(
      column: $table.assignmentDate, builder: (column) => column);

  GeneratedColumn<String> get shiftSlot =>
      $composableBuilder(column: $table.shiftSlot, builder: (column) => column);

  GeneratedColumn<int> get plannedFractionBp => $composableBuilder(
      column: $table.plannedFractionBp, builder: (column) => column);

  GeneratedColumn<int> get overrideCustomerRatePaise => $composableBuilder(
      column: $table.overrideCustomerRatePaise, builder: (column) => column);

  GeneratedColumn<int> get overrideWorkerRatePaise => $composableBuilder(
      column: $table.overrideWorkerRatePaise, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkSitesTableAnnotationComposer get workSiteId {
    final $$WorkSitesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableAnnotationComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkersTableAnnotationComposer get workerId {
    final $$WorkersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableAnnotationComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> attendanceAllocationsRefs<T extends Object>(
      Expression<T> Function($$AttendanceAllocationsTableAnnotationComposer a)
          f) {
    final $$AttendanceAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceAllocations,
            getReferencedColumn: (t) => t.siteAssignmentId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.attendanceAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$SiteAssignmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SiteAssignmentsTable,
    SiteAssignment,
    $$SiteAssignmentsTableFilterComposer,
    $$SiteAssignmentsTableOrderingComposer,
    $$SiteAssignmentsTableAnnotationComposer,
    $$SiteAssignmentsTableCreateCompanionBuilder,
    $$SiteAssignmentsTableUpdateCompanionBuilder,
    (SiteAssignment, $$SiteAssignmentsTableReferences),
    SiteAssignment,
    PrefetchHooks Function(
        {bool workSiteId, bool workerId, bool attendanceAllocationsRefs})> {
  $$SiteAssignmentsTableTableManager(
      _$AppDatabase db, $SiteAssignmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SiteAssignmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SiteAssignmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SiteAssignmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> workSiteId = const Value.absent(),
            Value<String> workerId = const Value.absent(),
            Value<String> assignmentDate = const Value.absent(),
            Value<String> shiftSlot = const Value.absent(),
            Value<int> plannedFractionBp = const Value.absent(),
            Value<int?> overrideCustomerRatePaise = const Value.absent(),
            Value<int?> overrideWorkerRatePaise = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SiteAssignmentsCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workSiteId: workSiteId,
            workerId: workerId,
            assignmentDate: assignmentDate,
            shiftSlot: shiftSlot,
            plannedFractionBp: plannedFractionBp,
            overrideCustomerRatePaise: overrideCustomerRatePaise,
            overrideWorkerRatePaise: overrideWorkerRatePaise,
            isActive: isActive,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String workSiteId,
            required String workerId,
            required String assignmentDate,
            required String shiftSlot,
            required int plannedFractionBp,
            Value<int?> overrideCustomerRatePaise = const Value.absent(),
            Value<int?> overrideWorkerRatePaise = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SiteAssignmentsCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workSiteId: workSiteId,
            workerId: workerId,
            assignmentDate: assignmentDate,
            shiftSlot: shiftSlot,
            plannedFractionBp: plannedFractionBp,
            overrideCustomerRatePaise: overrideCustomerRatePaise,
            overrideWorkerRatePaise: overrideWorkerRatePaise,
            isActive: isActive,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SiteAssignmentsTable, SiteAssignment>(table),
                    $$SiteAssignmentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workSiteId = false,
              workerId = false,
              attendanceAllocationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (attendanceAllocationsRefs) db.attendanceAllocations
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workSiteId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workSiteId,
                    referencedTable:
                        $$SiteAssignmentsTableReferences._workSiteIdTable(db),
                    referencedColumn: $$SiteAssignmentsTableReferences
                        ._workSiteIdTable(db)
                        .id,
                  ) as T;
                }
                if (workerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workerId,
                    referencedTable:
                        $$SiteAssignmentsTableReferences._workerIdTable(db),
                    referencedColumn:
                        $$SiteAssignmentsTableReferences._workerIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attendanceAllocationsRefs)
                    await $_getPrefetchedDataByColumns<
                            SiteAssignment,
                            $SiteAssignmentsTable,
                            AttendanceAllocation,
                            $AttendanceAllocationsTable>(
                        currentTable: table,
                        referencedTable: $$SiteAssignmentsTableReferences
                            ._attendanceAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SiteAssignmentsTableReferences(db, table, p0)
                                .attendanceAllocationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'site_assignment_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SiteAssignmentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SiteAssignmentsTable,
    SiteAssignment,
    $$SiteAssignmentsTableFilterComposer,
    $$SiteAssignmentsTableOrderingComposer,
    $$SiteAssignmentsTableAnnotationComposer,
    $$SiteAssignmentsTableCreateCompanionBuilder,
    $$SiteAssignmentsTableUpdateCompanionBuilder,
    (SiteAssignment, $$SiteAssignmentsTableReferences),
    SiteAssignment,
    PrefetchHooks Function(
        {bool workSiteId, bool workerId, bool attendanceAllocationsRefs})>;
typedef $$AttendanceRecordsTableCreateCompanionBuilder
    = AttendanceRecordsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String workerId,
  required String workDate,
  required String dayStatus,
  required int totalFractionBp,
  Value<int> totalCustomerChargePaise,
  Value<int> totalWorkerEarningPaise,
  Value<int> totalCommissionPaise,
  Value<String?> notes,
  Value<bool> isLockedBySettlement,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$AttendanceRecordsTableUpdateCompanionBuilder
    = AttendanceRecordsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> workerId,
  Value<String> workDate,
  Value<String> dayStatus,
  Value<int> totalFractionBp,
  Value<int> totalCustomerChargePaise,
  Value<int> totalWorkerEarningPaise,
  Value<int> totalCommissionPaise,
  Value<String?> notes,
  Value<bool> isLockedBySettlement,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$AttendanceRecordsTableReferences extends BaseReferences<
    _$AppDatabase, $AttendanceRecordsTable, AttendanceRecord> {
  $$AttendanceRecordsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkersTable _workerIdTable(_$AppDatabase db) =>
      db.workers.createAlias('attendance_records__worker_id__workers__id');

  $$WorkersTableProcessedTableManager get workerId {
    final $_column = $_itemColumn<String>('worker_id')!;

    final manager = $$WorkersTableTableManager($_db, $_db.workers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AttendanceAllocationsTable,
      List<AttendanceAllocation>> _attendanceAllocationsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.attendanceAllocations,
          aliasName:
              'attendance_records__id__attendance_allocations__attendance_record_id');

  $$AttendanceAllocationsTableProcessedTableManager
      get attendanceAllocationsRefs {
    final manager = $$AttendanceAllocationsTableTableManager(
            $_db, $_db.attendanceAllocations)
        .filter((f) =>
            f.attendanceRecordId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_attendanceAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AttendanceRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $AttendanceRecordsTable> {
  $$AttendanceRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workDate => $composableBuilder(
      column: $table.workDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dayStatus => $composableBuilder(
      column: $table.dayStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalFractionBp => $composableBuilder(
      column: $table.totalFractionBp,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalCustomerChargePaise => $composableBuilder(
      column: $table.totalCustomerChargePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalWorkerEarningPaise => $composableBuilder(
      column: $table.totalWorkerEarningPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalCommissionPaise => $composableBuilder(
      column: $table.totalCommissionPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isLockedBySettlement => $composableBuilder(
      column: $table.isLockedBySettlement,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkersTableFilterComposer get workerId {
    final $$WorkersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableFilterComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> attendanceAllocationsRefs(
      Expression<bool> Function($$AttendanceAllocationsTableFilterComposer f)
          f) {
    final $$AttendanceAllocationsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceAllocations,
            getReferencedColumn: (t) => t.attendanceRecordId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceAllocationsTableFilterComposer(
                  $db: $db,
                  $table: $db.attendanceAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$AttendanceRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendanceRecordsTable> {
  $$AttendanceRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workDate => $composableBuilder(
      column: $table.workDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dayStatus => $composableBuilder(
      column: $table.dayStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalFractionBp => $composableBuilder(
      column: $table.totalFractionBp,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalCustomerChargePaise => $composableBuilder(
      column: $table.totalCustomerChargePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalWorkerEarningPaise => $composableBuilder(
      column: $table.totalWorkerEarningPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalCommissionPaise => $composableBuilder(
      column: $table.totalCommissionPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isLockedBySettlement => $composableBuilder(
      column: $table.isLockedBySettlement,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkersTableOrderingComposer get workerId {
    final $$WorkersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableOrderingComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttendanceRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendanceRecordsTable> {
  $$AttendanceRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get workDate =>
      $composableBuilder(column: $table.workDate, builder: (column) => column);

  GeneratedColumn<String> get dayStatus =>
      $composableBuilder(column: $table.dayStatus, builder: (column) => column);

  GeneratedColumn<int> get totalFractionBp => $composableBuilder(
      column: $table.totalFractionBp, builder: (column) => column);

  GeneratedColumn<int> get totalCustomerChargePaise => $composableBuilder(
      column: $table.totalCustomerChargePaise, builder: (column) => column);

  GeneratedColumn<int> get totalWorkerEarningPaise => $composableBuilder(
      column: $table.totalWorkerEarningPaise, builder: (column) => column);

  GeneratedColumn<int> get totalCommissionPaise => $composableBuilder(
      column: $table.totalCommissionPaise, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isLockedBySettlement => $composableBuilder(
      column: $table.isLockedBySettlement, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkersTableAnnotationComposer get workerId {
    final $$WorkersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableAnnotationComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> attendanceAllocationsRefs<T extends Object>(
      Expression<T> Function($$AttendanceAllocationsTableAnnotationComposer a)
          f) {
    final $$AttendanceAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.attendanceAllocations,
            getReferencedColumn: (t) => t.attendanceRecordId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.attendanceAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$AttendanceRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AttendanceRecordsTable,
    AttendanceRecord,
    $$AttendanceRecordsTableFilterComposer,
    $$AttendanceRecordsTableOrderingComposer,
    $$AttendanceRecordsTableAnnotationComposer,
    $$AttendanceRecordsTableCreateCompanionBuilder,
    $$AttendanceRecordsTableUpdateCompanionBuilder,
    (AttendanceRecord, $$AttendanceRecordsTableReferences),
    AttendanceRecord,
    PrefetchHooks Function({bool workerId, bool attendanceAllocationsRefs})> {
  $$AttendanceRecordsTableTableManager(
      _$AppDatabase db, $AttendanceRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttendanceRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttendanceRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttendanceRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> workerId = const Value.absent(),
            Value<String> workDate = const Value.absent(),
            Value<String> dayStatus = const Value.absent(),
            Value<int> totalFractionBp = const Value.absent(),
            Value<int> totalCustomerChargePaise = const Value.absent(),
            Value<int> totalWorkerEarningPaise = const Value.absent(),
            Value<int> totalCommissionPaise = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isLockedBySettlement = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AttendanceRecordsCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            workDate: workDate,
            dayStatus: dayStatus,
            totalFractionBp: totalFractionBp,
            totalCustomerChargePaise: totalCustomerChargePaise,
            totalWorkerEarningPaise: totalWorkerEarningPaise,
            totalCommissionPaise: totalCommissionPaise,
            notes: notes,
            isLockedBySettlement: isLockedBySettlement,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String workerId,
            required String workDate,
            required String dayStatus,
            required int totalFractionBp,
            Value<int> totalCustomerChargePaise = const Value.absent(),
            Value<int> totalWorkerEarningPaise = const Value.absent(),
            Value<int> totalCommissionPaise = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isLockedBySettlement = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AttendanceRecordsCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            workDate: workDate,
            dayStatus: dayStatus,
            totalFractionBp: totalFractionBp,
            totalCustomerChargePaise: totalCustomerChargePaise,
            totalWorkerEarningPaise: totalWorkerEarningPaise,
            totalCommissionPaise: totalCommissionPaise,
            notes: notes,
            isLockedBySettlement: isLockedBySettlement,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AttendanceRecordsTable, AttendanceRecord>(
                        table),
                    $$AttendanceRecordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workerId = false, attendanceAllocationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (attendanceAllocationsRefs) db.attendanceAllocations
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workerId,
                    referencedTable:
                        $$AttendanceRecordsTableReferences._workerIdTable(db),
                    referencedColumn: $$AttendanceRecordsTableReferences
                        ._workerIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attendanceAllocationsRefs)
                    await $_getPrefetchedDataByColumns<
                            AttendanceRecord,
                            $AttendanceRecordsTable,
                            AttendanceAllocation,
                            $AttendanceAllocationsTable>(
                        currentTable: table,
                        referencedTable: $$AttendanceRecordsTableReferences
                            ._attendanceAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AttendanceRecordsTableReferences(db, table, p0)
                                .attendanceAllocationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'attendance_record_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AttendanceRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AttendanceRecordsTable,
    AttendanceRecord,
    $$AttendanceRecordsTableFilterComposer,
    $$AttendanceRecordsTableOrderingComposer,
    $$AttendanceRecordsTableAnnotationComposer,
    $$AttendanceRecordsTableCreateCompanionBuilder,
    $$AttendanceRecordsTableUpdateCompanionBuilder,
    (AttendanceRecord, $$AttendanceRecordsTableReferences),
    AttendanceRecord,
    PrefetchHooks Function({bool workerId, bool attendanceAllocationsRefs})>;
typedef $$AttendanceAllocationsTableCreateCompanionBuilder
    = AttendanceAllocationsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String attendanceRecordId,
  required String workSiteId,
  Value<String?> siteAssignmentId,
  required String workerId,
  required String workDate,
  required String shiftSlot,
  required String status,
  required int workFractionBp,
  required int customerRatePaise,
  required int workerRatePaise,
  required int commissionRatePaise,
  required String halfDayMethodSnapshot,
  required int customerChargePaise,
  required int workerEarningPaise,
  required int commissionPaise,
  Value<bool> isActive,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$AttendanceAllocationsTableUpdateCompanionBuilder
    = AttendanceAllocationsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> attendanceRecordId,
  Value<String> workSiteId,
  Value<String?> siteAssignmentId,
  Value<String> workerId,
  Value<String> workDate,
  Value<String> shiftSlot,
  Value<String> status,
  Value<int> workFractionBp,
  Value<int> customerRatePaise,
  Value<int> workerRatePaise,
  Value<int> commissionRatePaise,
  Value<String> halfDayMethodSnapshot,
  Value<int> customerChargePaise,
  Value<int> workerEarningPaise,
  Value<int> commissionPaise,
  Value<bool> isActive,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$AttendanceAllocationsTableReferences extends BaseReferences<
    _$AppDatabase, $AttendanceAllocationsTable, AttendanceAllocation> {
  $$AttendanceAllocationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AttendanceRecordsTable _attendanceRecordIdTable(_$AppDatabase db) =>
      db.attendanceRecords.createAlias(
          'attendance_allocations__attendance_record_id__attendance_records__id');

  $$AttendanceRecordsTableProcessedTableManager get attendanceRecordId {
    final $_column = $_itemColumn<String>('attendance_record_id')!;

    final manager =
        $$AttendanceRecordsTableTableManager($_db, $_db.attendanceRecords)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_attendanceRecordIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WorkSitesTable _workSiteIdTable(_$AppDatabase db) => db.workSites
      .createAlias('attendance_allocations__work_site_id__work_sites__id');

  $$WorkSitesTableProcessedTableManager get workSiteId {
    final $_column = $_itemColumn<String>('work_site_id')!;

    final manager = $$WorkSitesTableTableManager($_db, $_db.workSites)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workSiteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SiteAssignmentsTable _siteAssignmentIdTable(_$AppDatabase db) =>
      db.siteAssignments.createAlias(
          'attendance_allocations__site_assignment_id__site_assignments__id');

  $$SiteAssignmentsTableProcessedTableManager? get siteAssignmentId {
    final $_column = $_itemColumn<String>('site_assignment_id');
    if ($_column == null) return null;
    final manager =
        $$SiteAssignmentsTableTableManager($_db, $_db.siteAssignments)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_siteAssignmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WorkersTable _workerIdTable(_$AppDatabase db) =>
      db.workers.createAlias('attendance_allocations__worker_id__workers__id');

  $$WorkersTableProcessedTableManager get workerId {
    final $_column = $_itemColumn<String>('worker_id')!;

    final manager = $$WorkersTableTableManager($_db, $_db.workers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AttendanceAllocationsTableFilterComposer
    extends Composer<_$AppDatabase, $AttendanceAllocationsTable> {
  $$AttendanceAllocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workDate => $composableBuilder(
      column: $table.workDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get shiftSlot => $composableBuilder(
      column: $table.shiftSlot, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get workFractionBp => $composableBuilder(
      column: $table.workFractionBp,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get halfDayMethodSnapshot => $composableBuilder(
      column: $table.halfDayMethodSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get customerChargePaise => $composableBuilder(
      column: $table.customerChargePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get workerEarningPaise => $composableBuilder(
      column: $table.workerEarningPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get commissionPaise => $composableBuilder(
      column: $table.commissionPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$AttendanceRecordsTableFilterComposer get attendanceRecordId {
    final $$AttendanceRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.attendanceRecordId,
        referencedTable: $db.attendanceRecords,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttendanceRecordsTableFilterComposer(
              $db: $db,
              $table: $db.attendanceRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkSitesTableFilterComposer get workSiteId {
    final $$WorkSitesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableFilterComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SiteAssignmentsTableFilterComposer get siteAssignmentId {
    final $$SiteAssignmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.siteAssignmentId,
        referencedTable: $db.siteAssignments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SiteAssignmentsTableFilterComposer(
              $db: $db,
              $table: $db.siteAssignments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkersTableFilterComposer get workerId {
    final $$WorkersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableFilterComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttendanceAllocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendanceAllocationsTable> {
  $$AttendanceAllocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workDate => $composableBuilder(
      column: $table.workDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get shiftSlot => $composableBuilder(
      column: $table.shiftSlot, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get workFractionBp => $composableBuilder(
      column: $table.workFractionBp,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get halfDayMethodSnapshot => $composableBuilder(
      column: $table.halfDayMethodSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get customerChargePaise => $composableBuilder(
      column: $table.customerChargePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get workerEarningPaise => $composableBuilder(
      column: $table.workerEarningPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get commissionPaise => $composableBuilder(
      column: $table.commissionPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$AttendanceRecordsTableOrderingComposer get attendanceRecordId {
    final $$AttendanceRecordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.attendanceRecordId,
        referencedTable: $db.attendanceRecords,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttendanceRecordsTableOrderingComposer(
              $db: $db,
              $table: $db.attendanceRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkSitesTableOrderingComposer get workSiteId {
    final $$WorkSitesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableOrderingComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SiteAssignmentsTableOrderingComposer get siteAssignmentId {
    final $$SiteAssignmentsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.siteAssignmentId,
        referencedTable: $db.siteAssignments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SiteAssignmentsTableOrderingComposer(
              $db: $db,
              $table: $db.siteAssignments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkersTableOrderingComposer get workerId {
    final $$WorkersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableOrderingComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttendanceAllocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendanceAllocationsTable> {
  $$AttendanceAllocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get workDate =>
      $composableBuilder(column: $table.workDate, builder: (column) => column);

  GeneratedColumn<String> get shiftSlot =>
      $composableBuilder(column: $table.shiftSlot, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get workFractionBp => $composableBuilder(
      column: $table.workFractionBp, builder: (column) => column);

  GeneratedColumn<int> get customerRatePaise => $composableBuilder(
      column: $table.customerRatePaise, builder: (column) => column);

  GeneratedColumn<int> get workerRatePaise => $composableBuilder(
      column: $table.workerRatePaise, builder: (column) => column);

  GeneratedColumn<int> get commissionRatePaise => $composableBuilder(
      column: $table.commissionRatePaise, builder: (column) => column);

  GeneratedColumn<String> get halfDayMethodSnapshot => $composableBuilder(
      column: $table.halfDayMethodSnapshot, builder: (column) => column);

  GeneratedColumn<int> get customerChargePaise => $composableBuilder(
      column: $table.customerChargePaise, builder: (column) => column);

  GeneratedColumn<int> get workerEarningPaise => $composableBuilder(
      column: $table.workerEarningPaise, builder: (column) => column);

  GeneratedColumn<int> get commissionPaise => $composableBuilder(
      column: $table.commissionPaise, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$AttendanceRecordsTableAnnotationComposer get attendanceRecordId {
    final $$AttendanceRecordsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.attendanceRecordId,
            referencedTable: $db.attendanceRecords,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AttendanceRecordsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.attendanceRecords,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$WorkSitesTableAnnotationComposer get workSiteId {
    final $$WorkSitesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableAnnotationComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SiteAssignmentsTableAnnotationComposer get siteAssignmentId {
    final $$SiteAssignmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.siteAssignmentId,
        referencedTable: $db.siteAssignments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SiteAssignmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.siteAssignments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkersTableAnnotationComposer get workerId {
    final $$WorkersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableAnnotationComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttendanceAllocationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AttendanceAllocationsTable,
    AttendanceAllocation,
    $$AttendanceAllocationsTableFilterComposer,
    $$AttendanceAllocationsTableOrderingComposer,
    $$AttendanceAllocationsTableAnnotationComposer,
    $$AttendanceAllocationsTableCreateCompanionBuilder,
    $$AttendanceAllocationsTableUpdateCompanionBuilder,
    (AttendanceAllocation, $$AttendanceAllocationsTableReferences),
    AttendanceAllocation,
    PrefetchHooks Function(
        {bool attendanceRecordId,
        bool workSiteId,
        bool siteAssignmentId,
        bool workerId})> {
  $$AttendanceAllocationsTableTableManager(
      _$AppDatabase db, $AttendanceAllocationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttendanceAllocationsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$AttendanceAllocationsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttendanceAllocationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> attendanceRecordId = const Value.absent(),
            Value<String> workSiteId = const Value.absent(),
            Value<String?> siteAssignmentId = const Value.absent(),
            Value<String> workerId = const Value.absent(),
            Value<String> workDate = const Value.absent(),
            Value<String> shiftSlot = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> workFractionBp = const Value.absent(),
            Value<int> customerRatePaise = const Value.absent(),
            Value<int> workerRatePaise = const Value.absent(),
            Value<int> commissionRatePaise = const Value.absent(),
            Value<String> halfDayMethodSnapshot = const Value.absent(),
            Value<int> customerChargePaise = const Value.absent(),
            Value<int> workerEarningPaise = const Value.absent(),
            Value<int> commissionPaise = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AttendanceAllocationsCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            attendanceRecordId: attendanceRecordId,
            workSiteId: workSiteId,
            siteAssignmentId: siteAssignmentId,
            workerId: workerId,
            workDate: workDate,
            shiftSlot: shiftSlot,
            status: status,
            workFractionBp: workFractionBp,
            customerRatePaise: customerRatePaise,
            workerRatePaise: workerRatePaise,
            commissionRatePaise: commissionRatePaise,
            halfDayMethodSnapshot: halfDayMethodSnapshot,
            customerChargePaise: customerChargePaise,
            workerEarningPaise: workerEarningPaise,
            commissionPaise: commissionPaise,
            isActive: isActive,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String attendanceRecordId,
            required String workSiteId,
            Value<String?> siteAssignmentId = const Value.absent(),
            required String workerId,
            required String workDate,
            required String shiftSlot,
            required String status,
            required int workFractionBp,
            required int customerRatePaise,
            required int workerRatePaise,
            required int commissionRatePaise,
            required String halfDayMethodSnapshot,
            required int customerChargePaise,
            required int workerEarningPaise,
            required int commissionPaise,
            Value<bool> isActive = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AttendanceAllocationsCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            attendanceRecordId: attendanceRecordId,
            workSiteId: workSiteId,
            siteAssignmentId: siteAssignmentId,
            workerId: workerId,
            workDate: workDate,
            shiftSlot: shiftSlot,
            status: status,
            workFractionBp: workFractionBp,
            customerRatePaise: customerRatePaise,
            workerRatePaise: workerRatePaise,
            commissionRatePaise: commissionRatePaise,
            halfDayMethodSnapshot: halfDayMethodSnapshot,
            customerChargePaise: customerChargePaise,
            workerEarningPaise: workerEarningPaise,
            commissionPaise: commissionPaise,
            isActive: isActive,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AttendanceAllocationsTable,
                        AttendanceAllocation>(table),
                    $$AttendanceAllocationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {attendanceRecordId = false,
              workSiteId = false,
              siteAssignmentId = false,
              workerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (attendanceRecordId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.attendanceRecordId,
                    referencedTable: $$AttendanceAllocationsTableReferences
                        ._attendanceRecordIdTable(db),
                    referencedColumn: $$AttendanceAllocationsTableReferences
                        ._attendanceRecordIdTable(db)
                        .id,
                  ) as T;
                }
                if (workSiteId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workSiteId,
                    referencedTable: $$AttendanceAllocationsTableReferences
                        ._workSiteIdTable(db),
                    referencedColumn: $$AttendanceAllocationsTableReferences
                        ._workSiteIdTable(db)
                        .id,
                  ) as T;
                }
                if (siteAssignmentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.siteAssignmentId,
                    referencedTable: $$AttendanceAllocationsTableReferences
                        ._siteAssignmentIdTable(db),
                    referencedColumn: $$AttendanceAllocationsTableReferences
                        ._siteAssignmentIdTable(db)
                        .id,
                  ) as T;
                }
                if (workerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workerId,
                    referencedTable: $$AttendanceAllocationsTableReferences
                        ._workerIdTable(db),
                    referencedColumn: $$AttendanceAllocationsTableReferences
                        ._workerIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AttendanceAllocationsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $AttendanceAllocationsTable,
        AttendanceAllocation,
        $$AttendanceAllocationsTableFilterComposer,
        $$AttendanceAllocationsTableOrderingComposer,
        $$AttendanceAllocationsTableAnnotationComposer,
        $$AttendanceAllocationsTableCreateCompanionBuilder,
        $$AttendanceAllocationsTableUpdateCompanionBuilder,
        (AttendanceAllocation, $$AttendanceAllocationsTableReferences),
        AttendanceAllocation,
        PrefetchHooks Function(
            {bool attendanceRecordId,
            bool workSiteId,
            bool siteAssignmentId,
            bool workerId})>;
typedef $$WorkerAdvancesTableCreateCompanionBuilder = WorkerAdvancesCompanion
    Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String workerId,
  required String clientRequestId,
  required int amountPaise,
  required String advanceDate,
  required String paymentMethod,
  Value<String?> note,
  Value<bool> isReversal,
  Value<String?> reversesId,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$WorkerAdvancesTableUpdateCompanionBuilder = WorkerAdvancesCompanion
    Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> workerId,
  Value<String> clientRequestId,
  Value<int> amountPaise,
  Value<String> advanceDate,
  Value<String> paymentMethod,
  Value<String?> note,
  Value<bool> isReversal,
  Value<String?> reversesId,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$WorkerAdvancesTableReferences
    extends BaseReferences<_$AppDatabase, $WorkerAdvancesTable, WorkerAdvance> {
  $$WorkerAdvancesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkersTable _workerIdTable(_$AppDatabase db) =>
      db.workers.createAlias('worker_advances__worker_id__workers__id');

  $$WorkersTableProcessedTableManager get workerId {
    final $_column = $_itemColumn<String>('worker_id')!;

    final manager = $$WorkersTableTableManager($_db, $_db.workers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PaymentAllocationsTable, List<PaymentAllocation>>
      _paymentAllocationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.paymentAllocations,
              aliasName:
                  'worker_advances__id__payment_allocations__advance_id');

  $$PaymentAllocationsTableProcessedTableManager get paymentAllocationsRefs {
    final manager = $$PaymentAllocationsTableTableManager(
            $_db, $_db.paymentAllocations)
        .filter((f) => f.advanceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_paymentAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkerAdvancesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkerAdvancesTable> {
  $$WorkerAdvancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get advanceDate => $composableBuilder(
      column: $table.advanceDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isReversal => $composableBuilder(
      column: $table.isReversal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reversesId => $composableBuilder(
      column: $table.reversesId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkersTableFilterComposer get workerId {
    final $$WorkersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableFilterComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> paymentAllocationsRefs(
      Expression<bool> Function($$PaymentAllocationsTableFilterComposer f) f) {
    final $$PaymentAllocationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.paymentAllocations,
        getReferencedColumn: (t) => t.advanceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PaymentAllocationsTableFilterComposer(
              $db: $db,
              $table: $db.paymentAllocations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkerAdvancesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkerAdvancesTable> {
  $$WorkerAdvancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get advanceDate => $composableBuilder(
      column: $table.advanceDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isReversal => $composableBuilder(
      column: $table.isReversal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reversesId => $composableBuilder(
      column: $table.reversesId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkersTableOrderingComposer get workerId {
    final $$WorkersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableOrderingComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkerAdvancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkerAdvancesTable> {
  $$WorkerAdvancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => column);

  GeneratedColumn<String> get advanceDate => $composableBuilder(
      column: $table.advanceDate, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isReversal => $composableBuilder(
      column: $table.isReversal, builder: (column) => column);

  GeneratedColumn<String> get reversesId => $composableBuilder(
      column: $table.reversesId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkersTableAnnotationComposer get workerId {
    final $$WorkersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableAnnotationComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> paymentAllocationsRefs<T extends Object>(
      Expression<T> Function($$PaymentAllocationsTableAnnotationComposer a) f) {
    final $$PaymentAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.paymentAllocations,
            getReferencedColumn: (t) => t.advanceId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$PaymentAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.paymentAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$WorkerAdvancesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkerAdvancesTable,
    WorkerAdvance,
    $$WorkerAdvancesTableFilterComposer,
    $$WorkerAdvancesTableOrderingComposer,
    $$WorkerAdvancesTableAnnotationComposer,
    $$WorkerAdvancesTableCreateCompanionBuilder,
    $$WorkerAdvancesTableUpdateCompanionBuilder,
    (WorkerAdvance, $$WorkerAdvancesTableReferences),
    WorkerAdvance,
    PrefetchHooks Function({bool workerId, bool paymentAllocationsRefs})> {
  $$WorkerAdvancesTableTableManager(
      _$AppDatabase db, $WorkerAdvancesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkerAdvancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkerAdvancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkerAdvancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> workerId = const Value.absent(),
            Value<String> clientRequestId = const Value.absent(),
            Value<int> amountPaise = const Value.absent(),
            Value<String> advanceDate = const Value.absent(),
            Value<String> paymentMethod = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<bool> isReversal = const Value.absent(),
            Value<String?> reversesId = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkerAdvancesCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            clientRequestId: clientRequestId,
            amountPaise: amountPaise,
            advanceDate: advanceDate,
            paymentMethod: paymentMethod,
            note: note,
            isReversal: isReversal,
            reversesId: reversesId,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String workerId,
            required String clientRequestId,
            required int amountPaise,
            required String advanceDate,
            required String paymentMethod,
            Value<String?> note = const Value.absent(),
            Value<bool> isReversal = const Value.absent(),
            Value<String?> reversesId = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkerAdvancesCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            clientRequestId: clientRequestId,
            amountPaise: amountPaise,
            advanceDate: advanceDate,
            paymentMethod: paymentMethod,
            note: note,
            isReversal: isReversal,
            reversesId: reversesId,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WorkerAdvancesTable, WorkerAdvance>(table),
                    $$WorkerAdvancesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workerId = false, paymentAllocationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (paymentAllocationsRefs) db.paymentAllocations
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workerId,
                    referencedTable:
                        $$WorkerAdvancesTableReferences._workerIdTable(db),
                    referencedColumn:
                        $$WorkerAdvancesTableReferences._workerIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (paymentAllocationsRefs)
                    await $_getPrefetchedDataByColumns<
                            WorkerAdvance,
                            $WorkerAdvancesTable,
                            PaymentAllocation,
                            $PaymentAllocationsTable>(
                        currentTable: table,
                        referencedTable: $$WorkerAdvancesTableReferences
                            ._paymentAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkerAdvancesTableReferences(db, table, p0)
                                .paymentAllocationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'advance_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkerAdvancesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkerAdvancesTable,
    WorkerAdvance,
    $$WorkerAdvancesTableFilterComposer,
    $$WorkerAdvancesTableOrderingComposer,
    $$WorkerAdvancesTableAnnotationComposer,
    $$WorkerAdvancesTableCreateCompanionBuilder,
    $$WorkerAdvancesTableUpdateCompanionBuilder,
    (WorkerAdvance, $$WorkerAdvancesTableReferences),
    WorkerAdvance,
    PrefetchHooks Function({bool workerId, bool paymentAllocationsRefs})>;
typedef $$WeeklySettlementsTableCreateCompanionBuilder
    = WeeklySettlementsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String workerId,
  required String weekStartDate,
  required String weekEndDate,
  Value<int> fullDaysCount,
  Value<int> halfDaysCount,
  Value<int> absentDaysCount,
  Value<int> grossEarningsPaise,
  Value<int> advancesAppliedPaise,
  Value<int> previousPaymentsPaise,
  Value<int> paidAmountPaise,
  Value<String> status,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$WeeklySettlementsTableUpdateCompanionBuilder
    = WeeklySettlementsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> workerId,
  Value<String> weekStartDate,
  Value<String> weekEndDate,
  Value<int> fullDaysCount,
  Value<int> halfDaysCount,
  Value<int> absentDaysCount,
  Value<int> grossEarningsPaise,
  Value<int> advancesAppliedPaise,
  Value<int> previousPaymentsPaise,
  Value<int> paidAmountPaise,
  Value<String> status,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$WeeklySettlementsTableReferences extends BaseReferences<
    _$AppDatabase, $WeeklySettlementsTable, WeeklySettlement> {
  $$WeeklySettlementsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkersTable _workerIdTable(_$AppDatabase db) =>
      db.workers.createAlias('weekly_settlements__worker_id__workers__id');

  $$WorkersTableProcessedTableManager get workerId {
    final $_column = $_itemColumn<String>('worker_id')!;

    final manager = $$WorkersTableTableManager($_db, $_db.workers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$WorkerPaymentsTable, List<WorkerPayment>>
      _workerPaymentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workerPayments,
              aliasName:
                  'weekly_settlements__id__worker_payments__settlement_id');

  $$WorkerPaymentsTableProcessedTableManager get workerPaymentsRefs {
    final manager = $$WorkerPaymentsTableTableManager($_db, $_db.workerPayments)
        .filter(
            (f) => f.settlementId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_workerPaymentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PaymentAllocationsTable, List<PaymentAllocation>>
      _paymentAllocationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.paymentAllocations,
              aliasName:
                  'weekly_settlements__id__payment_allocations__settlement_id');

  $$PaymentAllocationsTableProcessedTableManager get paymentAllocationsRefs {
    final manager = $$PaymentAllocationsTableTableManager(
            $_db, $_db.paymentAllocations)
        .filter(
            (f) => f.settlementId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_paymentAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WeeklySettlementsTableFilterComposer
    extends Composer<_$AppDatabase, $WeeklySettlementsTable> {
  $$WeeklySettlementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get weekStartDate => $composableBuilder(
      column: $table.weekStartDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get weekEndDate => $composableBuilder(
      column: $table.weekEndDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fullDaysCount => $composableBuilder(
      column: $table.fullDaysCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get halfDaysCount => $composableBuilder(
      column: $table.halfDaysCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get absentDaysCount => $composableBuilder(
      column: $table.absentDaysCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get grossEarningsPaise => $composableBuilder(
      column: $table.grossEarningsPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get advancesAppliedPaise => $composableBuilder(
      column: $table.advancesAppliedPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get previousPaymentsPaise => $composableBuilder(
      column: $table.previousPaymentsPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get paidAmountPaise => $composableBuilder(
      column: $table.paidAmountPaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkersTableFilterComposer get workerId {
    final $$WorkersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableFilterComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> workerPaymentsRefs(
      Expression<bool> Function($$WorkerPaymentsTableFilterComposer f) f) {
    final $$WorkerPaymentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workerPayments,
        getReferencedColumn: (t) => t.settlementId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerPaymentsTableFilterComposer(
              $db: $db,
              $table: $db.workerPayments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> paymentAllocationsRefs(
      Expression<bool> Function($$PaymentAllocationsTableFilterComposer f) f) {
    final $$PaymentAllocationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.paymentAllocations,
        getReferencedColumn: (t) => t.settlementId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PaymentAllocationsTableFilterComposer(
              $db: $db,
              $table: $db.paymentAllocations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WeeklySettlementsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeeklySettlementsTable> {
  $$WeeklySettlementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get weekStartDate => $composableBuilder(
      column: $table.weekStartDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get weekEndDate => $composableBuilder(
      column: $table.weekEndDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fullDaysCount => $composableBuilder(
      column: $table.fullDaysCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get halfDaysCount => $composableBuilder(
      column: $table.halfDaysCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get absentDaysCount => $composableBuilder(
      column: $table.absentDaysCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get grossEarningsPaise => $composableBuilder(
      column: $table.grossEarningsPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get advancesAppliedPaise => $composableBuilder(
      column: $table.advancesAppliedPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get previousPaymentsPaise => $composableBuilder(
      column: $table.previousPaymentsPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get paidAmountPaise => $composableBuilder(
      column: $table.paidAmountPaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkersTableOrderingComposer get workerId {
    final $$WorkersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableOrderingComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WeeklySettlementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeeklySettlementsTable> {
  $$WeeklySettlementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get weekStartDate => $composableBuilder(
      column: $table.weekStartDate, builder: (column) => column);

  GeneratedColumn<String> get weekEndDate => $composableBuilder(
      column: $table.weekEndDate, builder: (column) => column);

  GeneratedColumn<int> get fullDaysCount => $composableBuilder(
      column: $table.fullDaysCount, builder: (column) => column);

  GeneratedColumn<int> get halfDaysCount => $composableBuilder(
      column: $table.halfDaysCount, builder: (column) => column);

  GeneratedColumn<int> get absentDaysCount => $composableBuilder(
      column: $table.absentDaysCount, builder: (column) => column);

  GeneratedColumn<int> get grossEarningsPaise => $composableBuilder(
      column: $table.grossEarningsPaise, builder: (column) => column);

  GeneratedColumn<int> get advancesAppliedPaise => $composableBuilder(
      column: $table.advancesAppliedPaise, builder: (column) => column);

  GeneratedColumn<int> get previousPaymentsPaise => $composableBuilder(
      column: $table.previousPaymentsPaise, builder: (column) => column);

  GeneratedColumn<int> get paidAmountPaise => $composableBuilder(
      column: $table.paidAmountPaise, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkersTableAnnotationComposer get workerId {
    final $$WorkersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableAnnotationComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> workerPaymentsRefs<T extends Object>(
      Expression<T> Function($$WorkerPaymentsTableAnnotationComposer a) f) {
    final $$WorkerPaymentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workerPayments,
        getReferencedColumn: (t) => t.settlementId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerPaymentsTableAnnotationComposer(
              $db: $db,
              $table: $db.workerPayments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> paymentAllocationsRefs<T extends Object>(
      Expression<T> Function($$PaymentAllocationsTableAnnotationComposer a) f) {
    final $$PaymentAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.paymentAllocations,
            getReferencedColumn: (t) => t.settlementId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$PaymentAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.paymentAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$WeeklySettlementsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WeeklySettlementsTable,
    WeeklySettlement,
    $$WeeklySettlementsTableFilterComposer,
    $$WeeklySettlementsTableOrderingComposer,
    $$WeeklySettlementsTableAnnotationComposer,
    $$WeeklySettlementsTableCreateCompanionBuilder,
    $$WeeklySettlementsTableUpdateCompanionBuilder,
    (WeeklySettlement, $$WeeklySettlementsTableReferences),
    WeeklySettlement,
    PrefetchHooks Function(
        {bool workerId,
        bool workerPaymentsRefs,
        bool paymentAllocationsRefs})> {
  $$WeeklySettlementsTableTableManager(
      _$AppDatabase db, $WeeklySettlementsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeeklySettlementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeeklySettlementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeeklySettlementsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> workerId = const Value.absent(),
            Value<String> weekStartDate = const Value.absent(),
            Value<String> weekEndDate = const Value.absent(),
            Value<int> fullDaysCount = const Value.absent(),
            Value<int> halfDaysCount = const Value.absent(),
            Value<int> absentDaysCount = const Value.absent(),
            Value<int> grossEarningsPaise = const Value.absent(),
            Value<int> advancesAppliedPaise = const Value.absent(),
            Value<int> previousPaymentsPaise = const Value.absent(),
            Value<int> paidAmountPaise = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WeeklySettlementsCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            weekStartDate: weekStartDate,
            weekEndDate: weekEndDate,
            fullDaysCount: fullDaysCount,
            halfDaysCount: halfDaysCount,
            absentDaysCount: absentDaysCount,
            grossEarningsPaise: grossEarningsPaise,
            advancesAppliedPaise: advancesAppliedPaise,
            previousPaymentsPaise: previousPaymentsPaise,
            paidAmountPaise: paidAmountPaise,
            status: status,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String workerId,
            required String weekStartDate,
            required String weekEndDate,
            Value<int> fullDaysCount = const Value.absent(),
            Value<int> halfDaysCount = const Value.absent(),
            Value<int> absentDaysCount = const Value.absent(),
            Value<int> grossEarningsPaise = const Value.absent(),
            Value<int> advancesAppliedPaise = const Value.absent(),
            Value<int> previousPaymentsPaise = const Value.absent(),
            Value<int> paidAmountPaise = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WeeklySettlementsCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            weekStartDate: weekStartDate,
            weekEndDate: weekEndDate,
            fullDaysCount: fullDaysCount,
            halfDaysCount: halfDaysCount,
            absentDaysCount: absentDaysCount,
            grossEarningsPaise: grossEarningsPaise,
            advancesAppliedPaise: advancesAppliedPaise,
            previousPaymentsPaise: previousPaymentsPaise,
            paidAmountPaise: paidAmountPaise,
            status: status,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WeeklySettlementsTable, WeeklySettlement>(
                        table),
                    $$WeeklySettlementsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workerId = false,
              workerPaymentsRefs = false,
              paymentAllocationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (workerPaymentsRefs) db.workerPayments,
                if (paymentAllocationsRefs) db.paymentAllocations
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workerId,
                    referencedTable:
                        $$WeeklySettlementsTableReferences._workerIdTable(db),
                    referencedColumn: $$WeeklySettlementsTableReferences
                        ._workerIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workerPaymentsRefs)
                    await $_getPrefetchedDataByColumns<
                            WeeklySettlement,
                            $WeeklySettlementsTable,
                            WorkerPayment,
                            $WorkerPaymentsTable>(
                        currentTable: table,
                        referencedTable: $$WeeklySettlementsTableReferences
                            ._workerPaymentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WeeklySettlementsTableReferences(db, table, p0)
                                .workerPaymentsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'settlement_id',
                        typedResults: items),
                  if (paymentAllocationsRefs)
                    await $_getPrefetchedDataByColumns<
                            WeeklySettlement,
                            $WeeklySettlementsTable,
                            PaymentAllocation,
                            $PaymentAllocationsTable>(
                        currentTable: table,
                        referencedTable: $$WeeklySettlementsTableReferences
                            ._paymentAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WeeklySettlementsTableReferences(db, table, p0)
                                .paymentAllocationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'settlement_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WeeklySettlementsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WeeklySettlementsTable,
    WeeklySettlement,
    $$WeeklySettlementsTableFilterComposer,
    $$WeeklySettlementsTableOrderingComposer,
    $$WeeklySettlementsTableAnnotationComposer,
    $$WeeklySettlementsTableCreateCompanionBuilder,
    $$WeeklySettlementsTableUpdateCompanionBuilder,
    (WeeklySettlement, $$WeeklySettlementsTableReferences),
    WeeklySettlement,
    PrefetchHooks Function(
        {bool workerId, bool workerPaymentsRefs, bool paymentAllocationsRefs})>;
typedef $$WorkerPaymentsTableCreateCompanionBuilder = WorkerPaymentsCompanion
    Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String workerId,
  Value<String?> settlementId,
  required String clientRequestId,
  required String receiptNumber,
  required int amountPaise,
  required String paymentDate,
  required String paymentMethod,
  Value<String?> note,
  Value<bool> isReversal,
  Value<String?> reversesId,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$WorkerPaymentsTableUpdateCompanionBuilder = WorkerPaymentsCompanion
    Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> workerId,
  Value<String?> settlementId,
  Value<String> clientRequestId,
  Value<String> receiptNumber,
  Value<int> amountPaise,
  Value<String> paymentDate,
  Value<String> paymentMethod,
  Value<String?> note,
  Value<bool> isReversal,
  Value<String?> reversesId,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$WorkerPaymentsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkerPaymentsTable, WorkerPayment> {
  $$WorkerPaymentsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkersTable _workerIdTable(_$AppDatabase db) =>
      db.workers.createAlias('worker_payments__worker_id__workers__id');

  $$WorkersTableProcessedTableManager get workerId {
    final $_column = $_itemColumn<String>('worker_id')!;

    final manager = $$WorkersTableTableManager($_db, $_db.workers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WeeklySettlementsTable _settlementIdTable(_$AppDatabase db) => db
      .weeklySettlements
      .createAlias('worker_payments__settlement_id__weekly_settlements__id');

  $$WeeklySettlementsTableProcessedTableManager? get settlementId {
    final $_column = $_itemColumn<String>('settlement_id');
    if ($_column == null) return null;
    final manager =
        $$WeeklySettlementsTableTableManager($_db, $_db.weeklySettlements)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_settlementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PaymentAllocationsTable, List<PaymentAllocation>>
      _paymentAllocationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.paymentAllocations,
              aliasName:
                  'worker_payments__id__payment_allocations__payment_id');

  $$PaymentAllocationsTableProcessedTableManager get paymentAllocationsRefs {
    final manager = $$PaymentAllocationsTableTableManager(
            $_db, $_db.paymentAllocations)
        .filter((f) => f.paymentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_paymentAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkerPaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkerPaymentsTable> {
  $$WorkerPaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get receiptNumber => $composableBuilder(
      column: $table.receiptNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isReversal => $composableBuilder(
      column: $table.isReversal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reversesId => $composableBuilder(
      column: $table.reversesId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkersTableFilterComposer get workerId {
    final $$WorkersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableFilterComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WeeklySettlementsTableFilterComposer get settlementId {
    final $$WeeklySettlementsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.settlementId,
        referencedTable: $db.weeklySettlements,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WeeklySettlementsTableFilterComposer(
              $db: $db,
              $table: $db.weeklySettlements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> paymentAllocationsRefs(
      Expression<bool> Function($$PaymentAllocationsTableFilterComposer f) f) {
    final $$PaymentAllocationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.paymentAllocations,
        getReferencedColumn: (t) => t.paymentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PaymentAllocationsTableFilterComposer(
              $db: $db,
              $table: $db.paymentAllocations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkerPaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkerPaymentsTable> {
  $$WorkerPaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get receiptNumber => $composableBuilder(
      column: $table.receiptNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isReversal => $composableBuilder(
      column: $table.isReversal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reversesId => $composableBuilder(
      column: $table.reversesId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkersTableOrderingComposer get workerId {
    final $$WorkersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableOrderingComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WeeklySettlementsTableOrderingComposer get settlementId {
    final $$WeeklySettlementsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.settlementId,
        referencedTable: $db.weeklySettlements,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WeeklySettlementsTableOrderingComposer(
              $db: $db,
              $table: $db.weeklySettlements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkerPaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkerPaymentsTable> {
  $$WorkerPaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId, builder: (column) => column);

  GeneratedColumn<String> get receiptNumber => $composableBuilder(
      column: $table.receiptNumber, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => column);

  GeneratedColumn<String> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isReversal => $composableBuilder(
      column: $table.isReversal, builder: (column) => column);

  GeneratedColumn<String> get reversesId => $composableBuilder(
      column: $table.reversesId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkersTableAnnotationComposer get workerId {
    final $$WorkersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workerId,
        referencedTable: $db.workers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkersTableAnnotationComposer(
              $db: $db,
              $table: $db.workers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WeeklySettlementsTableAnnotationComposer get settlementId {
    final $$WeeklySettlementsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.settlementId,
            referencedTable: $db.weeklySettlements,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WeeklySettlementsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.weeklySettlements,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> paymentAllocationsRefs<T extends Object>(
      Expression<T> Function($$PaymentAllocationsTableAnnotationComposer a) f) {
    final $$PaymentAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.paymentAllocations,
            getReferencedColumn: (t) => t.paymentId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$PaymentAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.paymentAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$WorkerPaymentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkerPaymentsTable,
    WorkerPayment,
    $$WorkerPaymentsTableFilterComposer,
    $$WorkerPaymentsTableOrderingComposer,
    $$WorkerPaymentsTableAnnotationComposer,
    $$WorkerPaymentsTableCreateCompanionBuilder,
    $$WorkerPaymentsTableUpdateCompanionBuilder,
    (WorkerPayment, $$WorkerPaymentsTableReferences),
    WorkerPayment,
    PrefetchHooks Function(
        {bool workerId, bool settlementId, bool paymentAllocationsRefs})> {
  $$WorkerPaymentsTableTableManager(
      _$AppDatabase db, $WorkerPaymentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkerPaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkerPaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkerPaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> workerId = const Value.absent(),
            Value<String?> settlementId = const Value.absent(),
            Value<String> clientRequestId = const Value.absent(),
            Value<String> receiptNumber = const Value.absent(),
            Value<int> amountPaise = const Value.absent(),
            Value<String> paymentDate = const Value.absent(),
            Value<String> paymentMethod = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<bool> isReversal = const Value.absent(),
            Value<String?> reversesId = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkerPaymentsCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            settlementId: settlementId,
            clientRequestId: clientRequestId,
            receiptNumber: receiptNumber,
            amountPaise: amountPaise,
            paymentDate: paymentDate,
            paymentMethod: paymentMethod,
            note: note,
            isReversal: isReversal,
            reversesId: reversesId,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String workerId,
            Value<String?> settlementId = const Value.absent(),
            required String clientRequestId,
            required String receiptNumber,
            required int amountPaise,
            required String paymentDate,
            required String paymentMethod,
            Value<String?> note = const Value.absent(),
            Value<bool> isReversal = const Value.absent(),
            Value<String?> reversesId = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkerPaymentsCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workerId: workerId,
            settlementId: settlementId,
            clientRequestId: clientRequestId,
            receiptNumber: receiptNumber,
            amountPaise: amountPaise,
            paymentDate: paymentDate,
            paymentMethod: paymentMethod,
            note: note,
            isReversal: isReversal,
            reversesId: reversesId,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WorkerPaymentsTable, WorkerPayment>(table),
                    $$WorkerPaymentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workerId = false,
              settlementId = false,
              paymentAllocationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (paymentAllocationsRefs) db.paymentAllocations
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workerId,
                    referencedTable:
                        $$WorkerPaymentsTableReferences._workerIdTable(db),
                    referencedColumn:
                        $$WorkerPaymentsTableReferences._workerIdTable(db).id,
                  ) as T;
                }
                if (settlementId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.settlementId,
                    referencedTable:
                        $$WorkerPaymentsTableReferences._settlementIdTable(db),
                    referencedColumn: $$WorkerPaymentsTableReferences
                        ._settlementIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (paymentAllocationsRefs)
                    await $_getPrefetchedDataByColumns<
                            WorkerPayment,
                            $WorkerPaymentsTable,
                            PaymentAllocation,
                            $PaymentAllocationsTable>(
                        currentTable: table,
                        referencedTable: $$WorkerPaymentsTableReferences
                            ._paymentAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkerPaymentsTableReferences(db, table, p0)
                                .paymentAllocationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'payment_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkerPaymentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkerPaymentsTable,
    WorkerPayment,
    $$WorkerPaymentsTableFilterComposer,
    $$WorkerPaymentsTableOrderingComposer,
    $$WorkerPaymentsTableAnnotationComposer,
    $$WorkerPaymentsTableCreateCompanionBuilder,
    $$WorkerPaymentsTableUpdateCompanionBuilder,
    (WorkerPayment, $$WorkerPaymentsTableReferences),
    WorkerPayment,
    PrefetchHooks Function(
        {bool workerId, bool settlementId, bool paymentAllocationsRefs})>;
typedef $$PaymentAllocationsTableCreateCompanionBuilder
    = PaymentAllocationsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String settlementId,
  Value<String?> paymentId,
  Value<String?> advanceId,
  required String allocationType,
  required int amountPaise,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$PaymentAllocationsTableUpdateCompanionBuilder
    = PaymentAllocationsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> settlementId,
  Value<String?> paymentId,
  Value<String?> advanceId,
  Value<String> allocationType,
  Value<int> amountPaise,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$PaymentAllocationsTableReferences extends BaseReferences<
    _$AppDatabase, $PaymentAllocationsTable, PaymentAllocation> {
  $$PaymentAllocationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WeeklySettlementsTable _settlementIdTable(_$AppDatabase db) =>
      db.weeklySettlements.createAlias(
          'payment_allocations__settlement_id__weekly_settlements__id');

  $$WeeklySettlementsTableProcessedTableManager get settlementId {
    final $_column = $_itemColumn<String>('settlement_id')!;

    final manager =
        $$WeeklySettlementsTableTableManager($_db, $_db.weeklySettlements)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_settlementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WorkerPaymentsTable _paymentIdTable(_$AppDatabase db) =>
      db.workerPayments
          .createAlias('payment_allocations__payment_id__worker_payments__id');

  $$WorkerPaymentsTableProcessedTableManager? get paymentId {
    final $_column = $_itemColumn<String>('payment_id');
    if ($_column == null) return null;
    final manager = $$WorkerPaymentsTableTableManager($_db, $_db.workerPayments)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WorkerAdvancesTable _advanceIdTable(_$AppDatabase db) =>
      db.workerAdvances
          .createAlias('payment_allocations__advance_id__worker_advances__id');

  $$WorkerAdvancesTableProcessedTableManager? get advanceId {
    final $_column = $_itemColumn<String>('advance_id');
    if ($_column == null) return null;
    final manager = $$WorkerAdvancesTableTableManager($_db, $_db.workerAdvances)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_advanceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PaymentAllocationsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentAllocationsTable> {
  $$PaymentAllocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get allocationType => $composableBuilder(
      column: $table.allocationType,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WeeklySettlementsTableFilterComposer get settlementId {
    final $$WeeklySettlementsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.settlementId,
        referencedTable: $db.weeklySettlements,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WeeklySettlementsTableFilterComposer(
              $db: $db,
              $table: $db.weeklySettlements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkerPaymentsTableFilterComposer get paymentId {
    final $$WorkerPaymentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.workerPayments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerPaymentsTableFilterComposer(
              $db: $db,
              $table: $db.workerPayments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkerAdvancesTableFilterComposer get advanceId {
    final $$WorkerAdvancesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.advanceId,
        referencedTable: $db.workerAdvances,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerAdvancesTableFilterComposer(
              $db: $db,
              $table: $db.workerAdvances,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PaymentAllocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentAllocationsTable> {
  $$PaymentAllocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get allocationType => $composableBuilder(
      column: $table.allocationType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WeeklySettlementsTableOrderingComposer get settlementId {
    final $$WeeklySettlementsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.settlementId,
        referencedTable: $db.weeklySettlements,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WeeklySettlementsTableOrderingComposer(
              $db: $db,
              $table: $db.weeklySettlements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkerPaymentsTableOrderingComposer get paymentId {
    final $$WorkerPaymentsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.workerPayments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerPaymentsTableOrderingComposer(
              $db: $db,
              $table: $db.workerPayments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkerAdvancesTableOrderingComposer get advanceId {
    final $$WorkerAdvancesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.advanceId,
        referencedTable: $db.workerAdvances,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerAdvancesTableOrderingComposer(
              $db: $db,
              $table: $db.workerAdvances,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PaymentAllocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentAllocationsTable> {
  $$PaymentAllocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get allocationType => $composableBuilder(
      column: $table.allocationType, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WeeklySettlementsTableAnnotationComposer get settlementId {
    final $$WeeklySettlementsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.settlementId,
            referencedTable: $db.weeklySettlements,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WeeklySettlementsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.weeklySettlements,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$WorkerPaymentsTableAnnotationComposer get paymentId {
    final $$WorkerPaymentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.workerPayments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerPaymentsTableAnnotationComposer(
              $db: $db,
              $table: $db.workerPayments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkerAdvancesTableAnnotationComposer get advanceId {
    final $$WorkerAdvancesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.advanceId,
        referencedTable: $db.workerAdvances,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkerAdvancesTableAnnotationComposer(
              $db: $db,
              $table: $db.workerAdvances,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PaymentAllocationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PaymentAllocationsTable,
    PaymentAllocation,
    $$PaymentAllocationsTableFilterComposer,
    $$PaymentAllocationsTableOrderingComposer,
    $$PaymentAllocationsTableAnnotationComposer,
    $$PaymentAllocationsTableCreateCompanionBuilder,
    $$PaymentAllocationsTableUpdateCompanionBuilder,
    (PaymentAllocation, $$PaymentAllocationsTableReferences),
    PaymentAllocation,
    PrefetchHooks Function(
        {bool settlementId, bool paymentId, bool advanceId})> {
  $$PaymentAllocationsTableTableManager(
      _$AppDatabase db, $PaymentAllocationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentAllocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentAllocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentAllocationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> settlementId = const Value.absent(),
            Value<String?> paymentId = const Value.absent(),
            Value<String?> advanceId = const Value.absent(),
            Value<String> allocationType = const Value.absent(),
            Value<int> amountPaise = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PaymentAllocationsCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            settlementId: settlementId,
            paymentId: paymentId,
            advanceId: advanceId,
            allocationType: allocationType,
            amountPaise: amountPaise,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String settlementId,
            Value<String?> paymentId = const Value.absent(),
            Value<String?> advanceId = const Value.absent(),
            required String allocationType,
            required int amountPaise,
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PaymentAllocationsCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            settlementId: settlementId,
            paymentId: paymentId,
            advanceId: advanceId,
            allocationType: allocationType,
            amountPaise: amountPaise,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PaymentAllocationsTable, PaymentAllocation>(
                        table),
                    $$PaymentAllocationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {settlementId = false, paymentId = false, advanceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (settlementId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.settlementId,
                    referencedTable: $$PaymentAllocationsTableReferences
                        ._settlementIdTable(db),
                    referencedColumn: $$PaymentAllocationsTableReferences
                        ._settlementIdTable(db)
                        .id,
                  ) as T;
                }
                if (paymentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.paymentId,
                    referencedTable:
                        $$PaymentAllocationsTableReferences._paymentIdTable(db),
                    referencedColumn: $$PaymentAllocationsTableReferences
                        ._paymentIdTable(db)
                        .id,
                  ) as T;
                }
                if (advanceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.advanceId,
                    referencedTable:
                        $$PaymentAllocationsTableReferences._advanceIdTable(db),
                    referencedColumn: $$PaymentAllocationsTableReferences
                        ._advanceIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PaymentAllocationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PaymentAllocationsTable,
    PaymentAllocation,
    $$PaymentAllocationsTableFilterComposer,
    $$PaymentAllocationsTableOrderingComposer,
    $$PaymentAllocationsTableAnnotationComposer,
    $$PaymentAllocationsTableCreateCompanionBuilder,
    $$PaymentAllocationsTableUpdateCompanionBuilder,
    (PaymentAllocation, $$PaymentAllocationsTableReferences),
    PaymentAllocation,
    PrefetchHooks Function(
        {bool settlementId, bool paymentId, bool advanceId})>;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String entityType,
  required String entityId,
  required String action,
  Value<String?> beforeDataJson,
  Value<String?> afterDataJson,
  Value<String?> reason,
  required String createdAt,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> action,
  Value<String?> beforeDataJson,
  Value<String?> afterDataJson,
  Value<String?> reason,
  Value<String> createdAt,
  Value<int> rowid,
});

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get beforeDataJson => $composableBuilder(
      column: $table.beforeDataJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get afterDataJson => $composableBuilder(
      column: $table.afterDataJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get beforeDataJson => $composableBuilder(
      column: $table.beforeDataJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get afterDataJson => $composableBuilder(
      column: $table.afterDataJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get beforeDataJson => $composableBuilder(
      column: $table.beforeDataJson, builder: (column) => column);

  GeneratedColumn<String> get afterDataJson => $composableBuilder(
      column: $table.afterDataJson, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AuditLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AuditLogsTable,
    AuditLog,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
    AuditLog,
    PrefetchHooks Function()> {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> entityType = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> action = const Value.absent(),
            Value<String?> beforeDataJson = const Value.absent(),
            Value<String?> afterDataJson = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditLogsCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            entityType: entityType,
            entityId: entityId,
            action: action,
            beforeDataJson: beforeDataJson,
            afterDataJson: afterDataJson,
            reason: reason,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String entityType,
            required String entityId,
            required String action,
            Value<String?> beforeDataJson = const Value.absent(),
            Value<String?> afterDataJson = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditLogsCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            entityType: entityType,
            entityId: entityId,
            action: action,
            beforeDataJson: beforeDataJson,
            afterDataJson: afterDataJson,
            reason: reason,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AuditLogsTable, AuditLog>(table),
                    BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AuditLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AuditLogsTable,
    AuditLog,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
    AuditLog,
    PrefetchHooks Function()>;
typedef $$SiteOwnerPaymentsTableCreateCompanionBuilder
    = SiteOwnerPaymentsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  required String id,
  required String contractorId,
  required String workSiteId,
  required String clientRequestId,
  required int amountPaise,
  required String paymentDate,
  required String paymentMethod,
  Value<String?> note,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$SiteOwnerPaymentsTableUpdateCompanionBuilder
    = SiteOwnerPaymentsCompanion Function({
  Value<String> syncStatus,
  Value<int?> serverVersion,
  Value<String?> lastSyncedAt,
  Value<String?> lastSyncError,
  Value<String> id,
  Value<String> contractorId,
  Value<String> workSiteId,
  Value<String> clientRequestId,
  Value<int> amountPaise,
  Value<String> paymentDate,
  Value<String> paymentMethod,
  Value<String?> note,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$SiteOwnerPaymentsTableReferences extends BaseReferences<
    _$AppDatabase, $SiteOwnerPaymentsTable, SiteOwnerPayment> {
  $$SiteOwnerPaymentsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkSitesTable _workSiteIdTable(_$AppDatabase db) => db.workSites
      .createAlias('site_owner_payments__work_site_id__work_sites__id');

  $$WorkSitesTableProcessedTableManager get workSiteId {
    final $_column = $_itemColumn<String>('work_site_id')!;

    final manager = $$WorkSitesTableTableManager($_db, $_db.workSites)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workSiteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$SiteOwnerPaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $SiteOwnerPaymentsTable> {
  $$SiteOwnerPaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkSitesTableFilterComposer get workSiteId {
    final $$WorkSitesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableFilterComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SiteOwnerPaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SiteOwnerPaymentsTable> {
  $$SiteOwnerPaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contractorId => $composableBuilder(
      column: $table.contractorId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkSitesTableOrderingComposer get workSiteId {
    final $$WorkSitesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableOrderingComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SiteOwnerPaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SiteOwnerPaymentsTable> {
  $$SiteOwnerPaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
      column: $table.lastSyncError, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contractorId => $composableBuilder(
      column: $table.contractorId, builder: (column) => column);

  GeneratedColumn<String> get clientRequestId => $composableBuilder(
      column: $table.clientRequestId, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
      column: $table.amountPaise, builder: (column) => column);

  GeneratedColumn<String> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkSitesTableAnnotationComposer get workSiteId {
    final $$WorkSitesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workSiteId,
        referencedTable: $db.workSites,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkSitesTableAnnotationComposer(
              $db: $db,
              $table: $db.workSites,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SiteOwnerPaymentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SiteOwnerPaymentsTable,
    SiteOwnerPayment,
    $$SiteOwnerPaymentsTableFilterComposer,
    $$SiteOwnerPaymentsTableOrderingComposer,
    $$SiteOwnerPaymentsTableAnnotationComposer,
    $$SiteOwnerPaymentsTableCreateCompanionBuilder,
    $$SiteOwnerPaymentsTableUpdateCompanionBuilder,
    (SiteOwnerPayment, $$SiteOwnerPaymentsTableReferences),
    SiteOwnerPayment,
    PrefetchHooks Function({bool workSiteId})> {
  $$SiteOwnerPaymentsTableTableManager(
      _$AppDatabase db, $SiteOwnerPaymentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SiteOwnerPaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SiteOwnerPaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SiteOwnerPaymentsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> contractorId = const Value.absent(),
            Value<String> workSiteId = const Value.absent(),
            Value<String> clientRequestId = const Value.absent(),
            Value<int> amountPaise = const Value.absent(),
            Value<String> paymentDate = const Value.absent(),
            Value<String> paymentMethod = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SiteOwnerPaymentsCompanion(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workSiteId: workSiteId,
            clientRequestId: clientRequestId,
            amountPaise: amountPaise,
            paymentDate: paymentDate,
            paymentMethod: paymentMethod,
            note: note,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> syncStatus = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<String?> lastSyncedAt = const Value.absent(),
            Value<String?> lastSyncError = const Value.absent(),
            required String id,
            required String contractorId,
            required String workSiteId,
            required String clientRequestId,
            required int amountPaise,
            required String paymentDate,
            required String paymentMethod,
            Value<String?> note = const Value.absent(),
            Value<int> version = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SiteOwnerPaymentsCompanion.insert(
            syncStatus: syncStatus,
            serverVersion: serverVersion,
            lastSyncedAt: lastSyncedAt,
            lastSyncError: lastSyncError,
            id: id,
            contractorId: contractorId,
            workSiteId: workSiteId,
            clientRequestId: clientRequestId,
            amountPaise: amountPaise,
            paymentDate: paymentDate,
            paymentMethod: paymentMethod,
            note: note,
            version: version,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SiteOwnerPaymentsTable, SiteOwnerPayment>(
                        table),
                    $$SiteOwnerPaymentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({workSiteId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workSiteId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workSiteId,
                    referencedTable:
                        $$SiteOwnerPaymentsTableReferences._workSiteIdTable(db),
                    referencedColumn: $$SiteOwnerPaymentsTableReferences
                        ._workSiteIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$SiteOwnerPaymentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SiteOwnerPaymentsTable,
    SiteOwnerPayment,
    $$SiteOwnerPaymentsTableFilterComposer,
    $$SiteOwnerPaymentsTableOrderingComposer,
    $$SiteOwnerPaymentsTableAnnotationComposer,
    $$SiteOwnerPaymentsTableCreateCompanionBuilder,
    $$SiteOwnerPaymentsTableUpdateCompanionBuilder,
    (SiteOwnerPayment, $$SiteOwnerPaymentsTableReferences),
    SiteOwnerPayment,
    PrefetchHooks Function({bool workSiteId})>;
typedef $$SyncQueueEntriesTableCreateCompanionBuilder
    = SyncQueueEntriesCompanion Function({
  required String id,
  required String clientMutationId,
  required String targetTable,
  required String entityId,
  required String operation,
  required String payloadJson,
  Value<int> attempts,
  Value<String?> nextRetryAt,
  Value<String> status,
  Value<String?> lastError,
  required String createdAt,
  Value<int> rowid,
});
typedef $$SyncQueueEntriesTableUpdateCompanionBuilder
    = SyncQueueEntriesCompanion Function({
  Value<String> id,
  Value<String> clientMutationId,
  Value<String> targetTable,
  Value<String> entityId,
  Value<String> operation,
  Value<String> payloadJson,
  Value<int> attempts,
  Value<String?> nextRetryAt,
  Value<String> status,
  Value<String?> lastError,
  Value<String> createdAt,
  Value<int> rowid,
});

class $$SyncQueueEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientMutationId => $composableBuilder(
      column: $table.clientMutationId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetTable => $composableBuilder(
      column: $table.targetTable, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nextRetryAt => $composableBuilder(
      column: $table.nextRetryAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$SyncQueueEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientMutationId => $composableBuilder(
      column: $table.clientMutationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetTable => $composableBuilder(
      column: $table.targetTable, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nextRetryAt => $composableBuilder(
      column: $table.nextRetryAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$SyncQueueEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientMutationId => $composableBuilder(
      column: $table.clientMutationId, builder: (column) => column);

  GeneratedColumn<String> get targetTable => $composableBuilder(
      column: $table.targetTable, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get nextRetryAt => $composableBuilder(
      column: $table.nextRetryAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQueueEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQueueEntriesTable,
    SyncQueueEntry,
    $$SyncQueueEntriesTableFilterComposer,
    $$SyncQueueEntriesTableOrderingComposer,
    $$SyncQueueEntriesTableAnnotationComposer,
    $$SyncQueueEntriesTableCreateCompanionBuilder,
    $$SyncQueueEntriesTableUpdateCompanionBuilder,
    (
      SyncQueueEntry,
      BaseReferences<_$AppDatabase, $SyncQueueEntriesTable, SyncQueueEntry>
    ),
    SyncQueueEntry,
    PrefetchHooks Function()> {
  $$SyncQueueEntriesTableTableManager(
      _$AppDatabase db, $SyncQueueEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> clientMutationId = const Value.absent(),
            Value<String> targetTable = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> nextRetryAt = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncQueueEntriesCompanion(
            id: id,
            clientMutationId: clientMutationId,
            targetTable: targetTable,
            entityId: entityId,
            operation: operation,
            payloadJson: payloadJson,
            attempts: attempts,
            nextRetryAt: nextRetryAt,
            status: status,
            lastError: lastError,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String clientMutationId,
            required String targetTable,
            required String entityId,
            required String operation,
            required String payloadJson,
            Value<int> attempts = const Value.absent(),
            Value<String?> nextRetryAt = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncQueueEntriesCompanion.insert(
            id: id,
            clientMutationId: clientMutationId,
            targetTable: targetTable,
            entityId: entityId,
            operation: operation,
            payloadJson: payloadJson,
            attempts: attempts,
            nextRetryAt: nextRetryAt,
            status: status,
            lastError: lastError,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SyncQueueEntriesTable, SyncQueueEntry>(table),
                    BaseReferences<_$AppDatabase, $SyncQueueEntriesTable,
                        SyncQueueEntry>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncQueueEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncQueueEntriesTable,
    SyncQueueEntry,
    $$SyncQueueEntriesTableFilterComposer,
    $$SyncQueueEntriesTableOrderingComposer,
    $$SyncQueueEntriesTableAnnotationComposer,
    $$SyncQueueEntriesTableCreateCompanionBuilder,
    $$SyncQueueEntriesTableUpdateCompanionBuilder,
    (
      SyncQueueEntry,
      BaseReferences<_$AppDatabase, $SyncQueueEntriesTable, SyncQueueEntry>
    ),
    SyncQueueEntry,
    PrefetchHooks Function()>;
typedef $$SyncMetadataEntriesTableCreateCompanionBuilder
    = SyncMetadataEntriesCompanion Function({
  required String targetTable,
  Value<String?> lastPulledAt,
  Value<String?> lastPushSuccessAt,
  Value<int> rowid,
});
typedef $$SyncMetadataEntriesTableUpdateCompanionBuilder
    = SyncMetadataEntriesCompanion Function({
  Value<String> targetTable,
  Value<String?> lastPulledAt,
  Value<String?> lastPushSuccessAt,
  Value<int> rowid,
});

class $$SyncMetadataEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get targetTable => $composableBuilder(
      column: $table.targetTable, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastPulledAt => $composableBuilder(
      column: $table.lastPulledAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastPushSuccessAt => $composableBuilder(
      column: $table.lastPushSuccessAt,
      builder: (column) => ColumnFilters(column));
}

class $$SyncMetadataEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get targetTable => $composableBuilder(
      column: $table.targetTable, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastPulledAt => $composableBuilder(
      column: $table.lastPulledAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastPushSuccessAt => $composableBuilder(
      column: $table.lastPushSuccessAt,
      builder: (column) => ColumnOrderings(column));
}

class $$SyncMetadataEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get targetTable => $composableBuilder(
      column: $table.targetTable, builder: (column) => column);

  GeneratedColumn<String> get lastPulledAt => $composableBuilder(
      column: $table.lastPulledAt, builder: (column) => column);

  GeneratedColumn<String> get lastPushSuccessAt => $composableBuilder(
      column: $table.lastPushSuccessAt, builder: (column) => column);
}

class $$SyncMetadataEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncMetadataEntriesTable,
    SyncMetadataEntry,
    $$SyncMetadataEntriesTableFilterComposer,
    $$SyncMetadataEntriesTableOrderingComposer,
    $$SyncMetadataEntriesTableAnnotationComposer,
    $$SyncMetadataEntriesTableCreateCompanionBuilder,
    $$SyncMetadataEntriesTableUpdateCompanionBuilder,
    (
      SyncMetadataEntry,
      BaseReferences<_$AppDatabase, $SyncMetadataEntriesTable,
          SyncMetadataEntry>
    ),
    SyncMetadataEntry,
    PrefetchHooks Function()> {
  $$SyncMetadataEntriesTableTableManager(
      _$AppDatabase db, $SyncMetadataEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMetadataEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMetadataEntriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncMetadataEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> targetTable = const Value.absent(),
            Value<String?> lastPulledAt = const Value.absent(),
            Value<String?> lastPushSuccessAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncMetadataEntriesCompanion(
            targetTable: targetTable,
            lastPulledAt: lastPulledAt,
            lastPushSuccessAt: lastPushSuccessAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String targetTable,
            Value<String?> lastPulledAt = const Value.absent(),
            Value<String?> lastPushSuccessAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncMetadataEntriesCompanion.insert(
            targetTable: targetTable,
            lastPulledAt: lastPulledAt,
            lastPushSuccessAt: lastPushSuccessAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SyncMetadataEntriesTable, SyncMetadataEntry>(
                        table),
                    BaseReferences<_$AppDatabase, $SyncMetadataEntriesTable,
                        SyncMetadataEntry>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncMetadataEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncMetadataEntriesTable,
    SyncMetadataEntry,
    $$SyncMetadataEntriesTableFilterComposer,
    $$SyncMetadataEntriesTableOrderingComposer,
    $$SyncMetadataEntriesTableAnnotationComposer,
    $$SyncMetadataEntriesTableCreateCompanionBuilder,
    $$SyncMetadataEntriesTableUpdateCompanionBuilder,
    (
      SyncMetadataEntry,
      BaseReferences<_$AppDatabase, $SyncMetadataEntriesTable,
          SyncMetadataEntry>
    ),
    SyncMetadataEntry,
    PrefetchHooks Function()>;
typedef $$AppPreferencesTableCreateCompanionBuilder = AppPreferencesCompanion
    Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$AppPreferencesTableUpdateCompanionBuilder = AppPreferencesCompanion
    Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$AppPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$AppPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$AppPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppPreferencesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppPreferencesTable,
    AppPreference,
    $$AppPreferencesTableFilterComposer,
    $$AppPreferencesTableOrderingComposer,
    $$AppPreferencesTableAnnotationComposer,
    $$AppPreferencesTableCreateCompanionBuilder,
    $$AppPreferencesTableUpdateCompanionBuilder,
    (
      AppPreference,
      BaseReferences<_$AppDatabase, $AppPreferencesTable, AppPreference>
    ),
    AppPreference,
    PrefetchHooks Function()> {
  $$AppPreferencesTableTableManager(
      _$AppDatabase db, $AppPreferencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppPreferencesCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) =>
              AppPreferencesCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AppPreferencesTable, AppPreference>(table),
                    BaseReferences<_$AppDatabase, $AppPreferencesTable,
                        AppPreference>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppPreferencesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppPreferencesTable,
    AppPreference,
    $$AppPreferencesTableFilterComposer,
    $$AppPreferencesTableOrderingComposer,
    $$AppPreferencesTableAnnotationComposer,
    $$AppPreferencesTableCreateCompanionBuilder,
    $$AppPreferencesTableUpdateCompanionBuilder,
    (
      AppPreference,
      BaseReferences<_$AppDatabase, $AppPreferencesTable, AppPreference>
    ),
    AppPreference,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$WorkersTableTableManager get workers =>
      $$WorkersTableTableManager(_db, _db.workers);
  $$WorkerRateHistoriesTableTableManager get workerRateHistories =>
      $$WorkerRateHistoriesTableTableManager(_db, _db.workerRateHistories);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db, _db.customers);
  $$WorkSitesTableTableManager get workSites =>
      $$WorkSitesTableTableManager(_db, _db.workSites);
  $$SiteAssignmentsTableTableManager get siteAssignments =>
      $$SiteAssignmentsTableTableManager(_db, _db.siteAssignments);
  $$AttendanceRecordsTableTableManager get attendanceRecords =>
      $$AttendanceRecordsTableTableManager(_db, _db.attendanceRecords);
  $$AttendanceAllocationsTableTableManager get attendanceAllocations =>
      $$AttendanceAllocationsTableTableManager(_db, _db.attendanceAllocations);
  $$WorkerAdvancesTableTableManager get workerAdvances =>
      $$WorkerAdvancesTableTableManager(_db, _db.workerAdvances);
  $$WeeklySettlementsTableTableManager get weeklySettlements =>
      $$WeeklySettlementsTableTableManager(_db, _db.weeklySettlements);
  $$WorkerPaymentsTableTableManager get workerPayments =>
      $$WorkerPaymentsTableTableManager(_db, _db.workerPayments);
  $$PaymentAllocationsTableTableManager get paymentAllocations =>
      $$PaymentAllocationsTableTableManager(_db, _db.paymentAllocations);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$SiteOwnerPaymentsTableTableManager get siteOwnerPayments =>
      $$SiteOwnerPaymentsTableTableManager(_db, _db.siteOwnerPayments);
  $$SyncQueueEntriesTableTableManager get syncQueueEntries =>
      $$SyncQueueEntriesTableTableManager(_db, _db.syncQueueEntries);
  $$SyncMetadataEntriesTableTableManager get syncMetadataEntries =>
      $$SyncMetadataEntriesTableTableManager(_db, _db.syncMetadataEntries);
  $$AppPreferencesTableTableManager get appPreferences =>
      $$AppPreferencesTableTableManager(_db, _db.appPreferences);
}
