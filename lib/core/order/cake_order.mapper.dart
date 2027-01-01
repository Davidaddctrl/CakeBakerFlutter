// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'cake_order.dart';

class CakeOrderMapper extends ClassMapperBase<CakeOrder> {
  CakeOrderMapper._();

  static CakeOrderMapper? _instance;
  static CakeOrderMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CakeOrderMapper._());
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'CakeOrder';

  static int _$cakeTier(CakeOrder v) => v.cakeTier;
  static const Field<CakeOrder, int> _f$cakeTier = Field(
    'cakeTier',
    _$cakeTier,
  );
  static int _$amount(CakeOrder v) => v.amount;
  static const Field<CakeOrder, int> _f$amount = Field('amount', _$amount);
  static Decimal _$salePrice(CakeOrder v) => v.salePrice;
  static const Field<CakeOrder, Decimal> _f$salePrice = Field(
    'salePrice',
    _$salePrice,
  );
  static double _$remainingTime(CakeOrder v) => v.remainingTime;
  static const Field<CakeOrder, double> _f$remainingTime = Field(
    'remainingTime',
    _$remainingTime,
  );
  static double _$totalTime(CakeOrder v) => v.totalTime;
  static const Field<CakeOrder, double> _f$totalTime = Field(
    'totalTime',
    _$totalTime,
  );
  static int _$id(CakeOrder v) => v.id;
  static const Field<CakeOrder, int> _f$id = Field('id', _$id);

  @override
  final MappableFields<CakeOrder> fields = const {
    #cakeTier: _f$cakeTier,
    #amount: _f$amount,
    #salePrice: _f$salePrice,
    #remainingTime: _f$remainingTime,
    #totalTime: _f$totalTime,
    #id: _f$id,
  };

  static CakeOrder _instantiate(DecodingData data) {
    return CakeOrder(
      cakeTier: data.dec(_f$cakeTier),
      amount: data.dec(_f$amount),
      salePrice: data.dec(_f$salePrice),
      remainingTime: data.dec(_f$remainingTime),
      totalTime: data.dec(_f$totalTime),
      id: data.dec(_f$id),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static CakeOrder fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CakeOrder>(map);
  }

  static CakeOrder fromJson(String json) {
    return ensureInitialized().decodeJson<CakeOrder>(json);
  }
}

mixin CakeOrderMappable {
  String toJson() {
    return CakeOrderMapper.ensureInitialized().encodeJson<CakeOrder>(
      this as CakeOrder,
    );
  }

  Map<String, dynamic> toMap() {
    return CakeOrderMapper.ensureInitialized().encodeMap<CakeOrder>(
      this as CakeOrder,
    );
  }

  CakeOrderCopyWith<CakeOrder, CakeOrder, CakeOrder> get copyWith =>
      _CakeOrderCopyWithImpl<CakeOrder, CakeOrder>(
        this as CakeOrder,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return CakeOrderMapper.ensureInitialized().stringifyValue(
      this as CakeOrder,
    );
  }

  @override
  bool operator ==(Object other) {
    return CakeOrderMapper.ensureInitialized().equalsValue(
      this as CakeOrder,
      other,
    );
  }

  @override
  int get hashCode {
    return CakeOrderMapper.ensureInitialized().hashValue(this as CakeOrder);
  }
}

extension CakeOrderValueCopy<$R, $Out> on ObjectCopyWith<$R, CakeOrder, $Out> {
  CakeOrderCopyWith<$R, CakeOrder, $Out> get $asCakeOrder =>
      $base.as((v, t, t2) => _CakeOrderCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class CakeOrderCopyWith<$R, $In extends CakeOrder, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    int? cakeTier,
    int? amount,
    Decimal? salePrice,
    double? remainingTime,
    double? totalTime,
    int? id,
  });
  CakeOrderCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CakeOrderCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CakeOrder, $Out>
    implements CakeOrderCopyWith<$R, CakeOrder, $Out> {
  _CakeOrderCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CakeOrder> $mapper =
      CakeOrderMapper.ensureInitialized();
  @override
  $R call({
    int? cakeTier,
    int? amount,
    Decimal? salePrice,
    double? remainingTime,
    double? totalTime,
    int? id,
  }) => $apply(
    FieldCopyWithData({
      if (cakeTier != null) #cakeTier: cakeTier,
      if (amount != null) #amount: amount,
      if (salePrice != null) #salePrice: salePrice,
      if (remainingTime != null) #remainingTime: remainingTime,
      if (totalTime != null) #totalTime: totalTime,
      if (id != null) #id: id,
    }),
  );
  @override
  CakeOrder $make(CopyWithData data) => CakeOrder(
    cakeTier: data.get(#cakeTier, or: $value.cakeTier),
    amount: data.get(#amount, or: $value.amount),
    salePrice: data.get(#salePrice, or: $value.salePrice),
    remainingTime: data.get(#remainingTime, or: $value.remainingTime),
    totalTime: data.get(#totalTime, or: $value.totalTime),
    id: data.get(#id, or: $value.id),
  );

  @override
  CakeOrderCopyWith<$R2, CakeOrder, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _CakeOrderCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

