// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'upgrade.dart';

class UpgradeMapper extends ClassMapperBase<Upgrade> {
  UpgradeMapper._();

  static UpgradeMapper? _instance;
  static UpgradeMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = UpgradeMapper._());
      MapperContainer.globals.useAll([DecimalMapper()]);
      UpgradeFunctionalityMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'Upgrade';

  static String _$upgradeId(Upgrade v) => v.upgradeId;
  static const Field<Upgrade, String> _f$upgradeId = Field(
    'upgradeId',
    _$upgradeId,
  );
  static String _$pageId(Upgrade v) => v.pageId;
  static const Field<Upgrade, String> _f$pageId = Field('pageId', _$pageId);
  static String _$name(Upgrade v) => v.name;
  static const Field<Upgrade, String> _f$name = Field('name', _$name);
  static String _$imageId(Upgrade v) => v.imageId;
  static const Field<Upgrade, String> _f$imageId = Field('imageId', _$imageId);
  static Decimal _$price(Upgrade v) => v.price;
  static const Field<Upgrade, Decimal> _f$price = Field('price', _$price);
  static int _$cakeTier(Upgrade v) => v.cakeTier;
  static const Field<Upgrade, int> _f$cakeTier = Field('cakeTier', _$cakeTier);
  static int _$level(Upgrade v) => v.level;
  static const Field<Upgrade, int> _f$level = Field('level', _$level);
  static int? _$maxLevel(Upgrade v) => v.maxLevel;
  static const Field<Upgrade, int> _f$maxLevel = Field('maxLevel', _$maxLevel);
  static UpgradeFunctionality _$functionality(Upgrade v) => v.functionality;
  static const Field<Upgrade, UpgradeFunctionality> _f$functionality = Field(
    'functionality',
    _$functionality,
  );

  @override
  final MappableFields<Upgrade> fields = const {
    #upgradeId: _f$upgradeId,
    #pageId: _f$pageId,
    #name: _f$name,
    #imageId: _f$imageId,
    #price: _f$price,
    #cakeTier: _f$cakeTier,
    #level: _f$level,
    #maxLevel: _f$maxLevel,
    #functionality: _f$functionality,
  };

  static Upgrade _instantiate(DecodingData data) {
    return Upgrade(
      upgradeId: data.dec(_f$upgradeId),
      pageId: data.dec(_f$pageId),
      name: data.dec(_f$name),
      imageId: data.dec(_f$imageId),
      price: data.dec(_f$price),
      cakeTier: data.dec(_f$cakeTier),
      level: data.dec(_f$level),
      maxLevel: data.dec(_f$maxLevel),
      functionality: data.dec(_f$functionality),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Upgrade fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Upgrade>(map);
  }

  static Upgrade fromJson(String json) {
    return ensureInitialized().decodeJson<Upgrade>(json);
  }
}

mixin UpgradeMappable {
  String toJson() {
    return UpgradeMapper.ensureInitialized().encodeJson<Upgrade>(
      this as Upgrade,
    );
  }

  Map<String, dynamic> toMap() {
    return UpgradeMapper.ensureInitialized().encodeMap<Upgrade>(
      this as Upgrade,
    );
  }

  @override
  String toString() {
    return UpgradeMapper.ensureInitialized().stringifyValue(this as Upgrade);
  }

  @override
  bool operator ==(Object other) {
    return UpgradeMapper.ensureInitialized().equalsValue(
      this as Upgrade,
      other,
    );
  }

  @override
  int get hashCode {
    return UpgradeMapper.ensureInitialized().hashValue(this as Upgrade);
  }
}

